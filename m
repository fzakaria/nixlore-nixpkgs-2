From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zigbee2mqtt: apply rfc42 and harden systemd unit
Date: Thu, 29 Apr 2021 19:05:08 +0000
Message-ID: <120529.c829513097@nixpkgs.nixlore.dev>
In-Reply-To: <120529@nixpkgs.nixlore.dev>
References: <120529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120529#issuecomment-829513097
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt
I had a go at testing your PR.
I'm having problems accessing the serial device.
Here's my log output from zigbee2mqtt:
```
Apr 29 20:49:50 homepi systemd[1]: Starting Zigbee2mqtt Service...
Apr 29 20:49:50 homepi systemd[1]: Started Zigbee2mqtt Service.
Apr 29 20:49:52 homepi zigbee2mqtt[923316]: Zigbee2MQTT:debug 2021-04-29 20:49:52: Loaded state from file /var/lib/zigbee2mqtt/state.json
Apr 29 20:49:52 homepi zigbee2mqtt[923316]: Zigbee2MQTT:info  2021-04-29 20:49:52: Logging to console and directory: '/var/lib/zigbee2mqtt/log/2021-04-29.20-49-51' filename: log.txt
Apr 29 20:49:52 homepi zigbee2mqtt[923316]: Zigbee2MQTT:debug 2021-04-29 20:49:52: Removing old log directory '/var/lib/zigbee2mqtt/log/2021-04-29.20-49-16'
Apr 29 20:49:52 homepi zigbee2mqtt[923316]: Zigbee2MQTT:info  2021-04-29 20:49:52: Starting Zigbee2MQTT version 1.18.1 (commit #unknown)
Apr 29 20:49:52 homepi zigbee2mqtt[923316]: Zigbee2MQTT:info  2021-04-29 20:49:52: Starting zigbee-herdsman (0.13.71)
Apr 29 20:49:52 homepi zigbee2mqtt[923316]: Zigbee2MQTT:debug 2021-04-29 20:49:52: Using zigbee-herdsman with settings: '{"adapter":{"concurrent":null,"delay":null},"backupPath":"/var/lib/zigbee2mqtt/coordinator_backup.json","databaseBackupPath":"/var/lib/zigbee2mqtt/database.db.backup","databasePath":"/var/lib/zigbee2mqtt/database.db","network":{"channelList":[25],"extendedPanID":[221,221,221,221,221,221,221,221],"networkKey":"HIDDEN","panID":6754},"serialPort":{"path":"/dev/serial/by-id/usb-Texas_Instruments_CC2538_USB_CDC-if00"}}'
Apr 29 20:49:53 homepi zigbee2mqtt[923316]: Zigbee2MQTT:error 2021-04-29 20:49:53: Error while starting zigbee-herdsman
Apr 29 20:49:53 homepi zigbee2mqtt[923316]: Zigbee2MQTT:error 2021-04-29 20:49:53: Failed to start zigbee
Apr 29 20:49:53 homepi zigbee2mqtt[923316]: Zigbee2MQTT:error 2021-04-29 20:49:53: Exiting...
Apr 29 20:49:53 homepi zigbee2mqtt[923316]: Zigbee2MQTT:error 2021-04-29 20:49:53: Error: Error while opening serialport 'Error: Error: Permission denied, cannot open /dev/serial/by-id/usb-Texas_Instruments_CC2538_USB_CDC-if00'
Apr 29 20:49:53 homepi zigbee2mqtt[923316]:     at Znp.<anonymous> (/nix/store/m4bg58alnnmdaj1fmr5qjhv96clv994i-node_zigbee2mqtt-1.18.1/lib/node_modules/zigbee2mqtt/node_modules/zigbee-herdsman/dist/adapter/z-stack/znp/znp.js:136:32)
Apr 29 20:49:53 homepi zigbee2mqtt[923316]:     at Generator.next (<anonymous>)
Apr 29 20:49:53 homepi zigbee2mqtt[923316]:     at /nix/store/m4bg58alnnmdaj1fmr5qjhv96clv994i-node_zigbee2mqtt-1.18.1/lib/node_modules/zigbee2mqtt/node_modules/zigbee-herdsman/dist/adapter/z-stack/znp/znp.js:27:71
Apr 29 20:49:53 homepi zigbee2mqtt[923316]:     at new Promise (<anonymous>)
Apr 29 20:49:53 homepi zigbee2mqtt[923316]:     at __awaiter (/nix/store/m4bg58alnnmdaj1fmr5qjhv96clv994i-node_zigbee2mqtt-1.18.1/lib/node_modules/zigbee2mqtt/node_modules/zigbee-herdsman/dist/adapter/z-stack/znp/znp.js:23:12)
Apr 29 20:49:53 homepi zigbee2mqtt[923316]:     at SerialPort.<anonymous> (/nix/store/m4bg58alnnmdaj1fmr5qjhv96clv994i-node_zigbee2mqtt-1.18.1/lib/node_modules/zigbee2mqtt/node_modules/zigbee-herdsman/dist/adapter/z-stack/znp/znp.js:134:49)
Apr 29 20:49:53 homepi zigbee2mqtt[923316]:     at SerialPort._error (/nix/store/m4bg58alnnmdaj1fmr5qjhv96clv994i-node_zigbee2mqtt-1.18.1/lib/node_modules/zigbee2mqtt/node_modules/zigbee-herdsman/node_modules/@serialport/stream/lib/index.js:198:14)
Apr 29 20:49:53 homepi zigbee2mqtt[923316]:     at /nix/store/m4bg58alnnmdaj1fmr5qjhv96clv994i-node_zigbee2mqtt-1.18.1/lib/node_modules/zigbee2mqtt/node_modules/zigbee-herdsman/node_modules/@serialport/stream/lib/index.js:242:1
```
And here my systemd unit:
```
# /nix/store/chb29bi7q1wn569gfabkmcgq1am7y8nz-unit-zigbee2mqtt.service/zigbee2mqtt.service
[Unit]
After=network.target
Description=Zigbee2mqtt Service

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/xq7mbznjqgjcjqgwgg9kh85igaw9gg2g-glibc-locales-2.32-39/lib/locale/locale-archive"
Environment="PATH=/nix/store/xs02fpnpkqfrhqqfsxx3lpj48wrapd00-coreutils-8.32/bin:/nix/store/jl2zrqjj1dzi9r9in7pl19zh47vsypn2-findutils-4.7.0/bin:/nix/store/mn3g1jdw67ibv2b7h887z9l4kh31sk29-gnugrep-3.6/bin:/nix/store/wwjpgh4yzw34b2k5lm7cqj564ccbr4d3-gnused-4.8/bin:/nix/store/ili7vamzgwwsndmq7rx6bn0ig8cr3wdw-systemd-247.3/bin:/nix/store/xs02fpnpkqfrhqqfsxx3lpj48wrapd00-coreutils-8.32/sbin:/nix/store/jl2zrqjj1dzi9r9in7pl19zh47vsypn2-findutils-4.7.0/sbin:/nix/store/mn3g1jdw67ibv2b7h887z9l4kh31sk29-gnugrep-3.6/sbin:/nix/store/wwjpgh4yzw34b2k5lm7cqj564ccbr4d3-gnused-4.8/sbin:/nix/store/ili7vamzgwwsndmq7rx6bn0ig8cr3wdw-systemd-247.3/sbin"
Environment="TZDIR=/nix/store/jq39whk68mj29wvzn2875ja019z8bp9g-tzdata-2020f/share/zoneinfo"
Environment="ZIGBEE2MQTT_DATA=/var/lib/zigbee2mqtt"



BindPaths=/dev/serial/by-id/usb-Texas_Instruments_CC2538_USB_CDC-if00
CapabilityBoundingSet=
DeviceAllow=/dev/serial/by-id/usb-Texas_Instruments_CC2538_USB_CDC-if00
DevicePolicy=closed
ExecStart=/nix/store/m4bg58alnnmdaj1fmr5qjhv96clv994i-node_zigbee2mqtt-1.18.1/bin/zigbee2mqtt
ExecStartPre=/nix/store/m1r33z9p7b8fbrhwjnz0ppbc6i44v65h-unit-script-zigbee2mqtt-pre-start/bin/zigbee2mqtt-pre-start
LockPersonality=true
MemoryDenyWriteExecute=false
NoNewPrivileges=true
PrivateDevices=true
PrivateTmp=true
PrivateUsers=true
ProcSubset=pid
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ProtectProc=invisible
ProtectSystem=strict
ReadWritePaths=/var/lib/zigbee2mqtt
RemoveIPC=true
Restart=on-failure
RestrictAddressFamilies=AF_INET
RestrictAddressFamilies=AF_INET6
RestrictNamespaces=true
RestrictRealtime=true
RestrictSUIDSGID=true
SystemCallArchitectures=native
SystemCallFilter=@system-service
SystemCallFilter=~@privileged
SystemCallFilter=~@resources
UMask=0077
User=zigbee2mqtt
WorkingDirectory=/var/lib/zigbee2mqtt
```
One thing, important to know, is that I did not build the whole machine with nixpkgs@59798a8c3f34b19c061ebdb5d407cecc5ddf3b0d but only imported the module from there.
The machine itself currently runs with nixpkgs@c6bd90d48fbb60297c9406edc1693b7aa66cd33b.
The reason for doing it this way, was that home-assistant did not build @59798a8c3f34b19c061ebdb5d407cecc5ddf3b0d.
I'm not sure if this could be a factor for the failure.
