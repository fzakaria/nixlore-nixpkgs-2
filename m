From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raspberrypi: update kernel, eeprom, firmware, libraspberrypi
Date: Wed, 14 Apr 2021 15:11:06 +0000
Message-ID: <118548.c819595306@nixpkgs.nixlore.dev>
In-Reply-To: <118548@nixpkgs.nixlore.dev>
References: <118548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118548#issuecomment-819595306
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `rpi-eeprom-update` just now.

```
[root@dione:~]# FIRMWARE_RELEASE_STATUS=stable rpi-eeprom-update -a
BCM2711 detected
Dedicated VL805 EEPROM detected
*** INSTALLING EEPROM UPDATES ***
Checking for updates in /nix/store/ym7j7a7pkx6c8rryrx3sg1h193fjr1d9-raspberrypi-eeprom-2021-03-18/share/rpi-eeprom/stable
Use raspi-config to select either the default-production release or latest update.
BOOTLOADER: update available
CURRENT: Fri May 15 10:05:52 AM UTC 2020 (1589537152)
 LATEST: Thu Mar 18 08:54:11 AM UTC 2021 (1616057651)
RELEASE: stable
VL805: update available
CURRENT: 000137ad
 LATEST: 000138a1
BOOTFS /boot
EEPROM updates pending. Please reboot to apply the update.

[root@dione:~]# reboot
Connection to dione closed by remote host.
Connection to dione closed.
```

On reboot the update happened.

```
PM_RSTS: 0x00001020
RPi: BOOTLOADER release VERSION:1b43d5b6 DATE: Mar 18 2021 TIME: 08:54:14 BOOTMODE: 0x00000006 part: 0 BUILD_TIMESTAMP=1616057651 0x1ca63f53 0x00c03111 0x0009882e
PM_RSTS: 0x00001020
part 00000000 reset_info 00000000
uSD voltage 3.3V
Initialising SDRAM 'Micron' 16Gb x2 total-size: 32 Gbit 3200
PCI reset
PCI reset
PCI reset
XHCI-STOP
xHC ver: 256 HCS: 05000420 fc000031 00e70004 HCC: 002841eb
xHC ver: 256 HCS: 05000420 fc000031 00e70004 HCC: 002841eb
xHC ports 5 slots 32 intrs 4
Reset USB port-power 1000 ms
xhci_set_port_power 1 0
xhci_set_port_power 2 0
xhci_set_port_power 3 0
xhci_set_port_power 4 0
xhci_set_port_power 5 0
xhci_set_port_power 1 1
xhci_set_port_power 2 1
xhci_set_port_power 3 1
xhci_set_port_power 4 1
xhci_set_port_power 5 1
XHCI-STOP
xHC ver: 256 HCS: 05000420 fc000031 00e70004 HCC: 002841eb
XHCI-STOP
xHC ver: 256 HCS: 05000420 fc000031 00e70004 HCC: 002841eb
xHC ver: 256 HCS: 05000420 fc000031 00e70004 HCC: 002841eb
xHC ports 5 slots 32 intrs 4
Boot mode: SD (01) order f4
SD HOST: 250000000 CTL0: 0x00000000 BUS: 100000 Hz actual: 100000 HZ div: 2500 (1250) status: 0x1fff0000 delay: 1080
SD HOST: 250000000 CTL0: 0x00000f00 BUS: 100000 Hz actual: 100000 HZ div: 2500 (1250) status: 0x1fff0000 delay: 1080
OCR c0ff8000 [2]
CID: 001b534d45433251543021a6552e0141
CSD: 400e00325b590001dcff7f800a404000
SD: bus-width: 4 spec: 2 SCR: 0x02858483 0x00000000
SD HOST: 250000000 CTL0: 0x00000f04 BUS: 50000000 Hz actual: 41666666 HZ div: 6 (3) status: 0x1fff0000 delay: 2
MBR: 0x00004000, 2097152 type: 0x0b
MBR: 0x00000000,       0 type: 0x00
MBR: 0x00000000,       0 type: 0x00
MBR: 0x00000000,       0 type: 0x00
Trying partition: 0
lba: 16384 oem: 'mkfs.fat' volume: ' FIRMWARE   '
rsc 32 fat-sectors 2048 c-count 261628 c-size 8 r-dir 2 r-sec 0
PM_RSTS: 0x00001020
Trying partition: 0
lba: 16384 oem: 'mkfs.fat' volume: ' FIRMWARE   '
rsc 32 fat-sectors 2048 c-count 261628 c-size 8 r-dir 2 r-sec 0
Read config.txt bytes      459 hnd 0x0000a9ed 
SIG vl805.sig 6246230ecd5b472902e6a49c95e857a5e3190c4fa6c462d6a8867e9a5e523a7c 0
Read vl805.bin bytes    99224 hnd 0x0000b476 
VL805 EEPROM is up to date
Read start4cd.elf bytes   793116 hnd 0x0000aca8 
Read fixup4cd.dat bytes     3187 hnd 0x0000aa80 
Firmware: 564e5f9b852b23a330b1764bcf0b2d022a20afd0 Feb 25 2021 12:10:56
0x00c03111 0x00000000 0x000000ff
MEM GPU: 16 ARM: 998 TOTAL: 1014
Starting start4cd.elf @ 0xff000200 partition 0
PCI reset
+
```

USB is still working :+1: 

```
[root@dione:~]# FIRMWARE_RELEASE_STATUS=stable rpi-eeprom-update 
BCM2711 detected
Dedicated VL805 EEPROM detected
Checking for updates in /nix/store/ym7j7a7pkx6c8rryrx3sg1h193fjr1d9-raspberrypi-eeprom-2021-03-18/share/rpi-eeprom/stable
Use raspi-config to select either the default-production release or latest update.
BOOTLOADER: up-to-date
CURRENT: Thu Mar 18 08:54:11 AM UTC 2021 (1616057651)
 LATEST: Thu Mar 18 08:54:11 AM UTC 2021 (1616057651)
RELEASE: stable
VL805: up-to-date
CURRENT: 000138a1
 LATEST: 000138a1
```
