#!/bin/bash
#
# Purpose: Start ntripclient

# will print binary output to stdout
# use as ./startntripclient.sh | hexdump to see 'meaningful' output

# ---------------------------------------------------------------------

# change these according to your needs; defaults to known public service
# that only requires a valid email address + any string as password

NTRIP_SERVER=rtk2go.com
NTRIP_PORT=2101
NTRIP_USER=toby.breckon-at-durham.ac.uk
NTRIP_PASS=xxxx
NTRIP_MOUNTPOINT=DURHAM_UNI_CS_UK
NTRIP_MODE=h

# ---------------------------------------------------------------------

DateStart=`date -u '+%s'`
SleepMin=10     # Wait min sec for next reconnect try
SleepMax=10000  # Wait max sec for next reconnect try
(while true; do
  ./ntripclient -N -M $NTRIP_MODE -s $NTRIP_SERVER -r $NTRIP_PORT -m $NTRIP_MOUNTPOINT \
                -u $NTRIP_USER -p $NTRIP_PASS
  if test $? -eq 0; then DateStart=`date -u '+%s'`; fi
  DateCurrent=`date -u '+%s'`
  SleepTime=`echo $DateStart $DateCurrent | awk '{printf("%d",($2-$1)*0.02)}'`
  if test $SleepTime -lt $SleepMin; then SleepTime=$SleepMin; fi
  if test $SleepTime -gt $SleepMax; then SleepTime=$SleepMax; fi
  # Sleep 2 percent of outage time before next reconnect try
  sleep $SleepTime
done) 

# ---------------------------------------------------------------------