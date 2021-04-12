From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Mon, 12 Apr 2021 00:07:19 +0000
Message-ID: <112677.c817397961@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#issuecomment-817397961
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm this boots mainline kernel. Get the serial up and running by adding
```nix
{
  boot.kernelParams = [
    "console=ttyS1,115200n8"
  ];
}
```
Unfortunately the serial is a bit messy.
```
PM_RSTS: 0x00001000
RPi: BOOTLOADER release VERSION:23a9f59b DATE: May 15 2020 TIME: 11:05:55 BOOTMODE: 0x00000006 part: 0 BUILD_TIMESTAMP=1589537152 0x1ca63f53 0x00c03111
uSD voltage 3.3V
Initialising SDRAM 'Micron' 16Gb x2 total-size: 32 Gbit 3200
Boot mode: SD (01) order f4
SD HOST: 250000000 CTL0: 0x00000000 BUS: 100000 Hz actual: 100000 HZ div: 2500 (1250) status: 0x1fff0000 delay: 1080
SD HOST: 250000000 CTL0: 0x00000f00 BUS: 100000 Hz actual: 100000 HZ div: 2500 (1250) status: 0x1fff0000 delay: 1080
CID: 001b534d45433251543021a6552e0141
CSD: 400e00325b590001dcff7f800a404000
SD: bus-width: 4 spec: 2 SCR: 0x02858483 0x00000000
SD HOST: 250000000 CTL0: 0x00000f04 BUS: 50000000 Hz actual: 41666666 HZ div: 6 (3) status: 0x1fff0000 delay: 2
MBR: 0x00004000, 2097152 type: 0x0b
MBR: 0x00000000,       0 type: 0x00
MBR: 0x00000000,       0 type: 0x00
MBR: 0x00000000,       0 type: 0x00
lba: 16384 oem: 'mkfs.fat' volume: ' FIRMWARE   '
rsc 32 fat-sectors 2048 c-count 261628 c-size 8 r-dir 2 r-sec 0
PM_RSTS: 0x00001000
Partition: 0
lba: 16384 oem: 'mkfs.fat' volume: ' FIRMWARE   '
rsc 32 fat-sectors 2048 c-count 261628 c-size 8 r-dir 2 r-sec 0
Read config.txt bytes      503 hnd 0x0000e567 hash '19c7f64fb7ca570a'
recover4.elf not found (6)
recovery.elf not found (6)
Read start4cd.elf bytes   793116 hnd 0x0000e820 hash '07c5561caf7563d6'
Read fixup4cd.dat bytes     3187 hnd 0x0000e5f8 hash 'b4d9d35bf0b62011'
0x00c03111 0x00000000 0x000000ff
MEM GPU: 16 ARM: 998 TOTAL: 1014
Starting start4cd.elf @ 0xff000200 partition 0



U-Boot 2021.01 (Jan 11 2021 - 18:11:43 +0000)

DRAM:  3.9 GiB
RPI 4 Model B (0xc03111)
MMC:   emmc2@7e340000: 0
Loading Environment from FAT... *** Warning - bad CRC, using default environment

In:    serial
Out:   serial
Err:   serial
Net:   eth0: ethernet@7d580000
PCIe BRCM: link up, 5.0 Gbps x1 (SSC)
starting USB...
Bus xhci_pci: Register 5000420 NbrPorts 5
Starting the controller
USB XHCI 1.00
scanning bus xhci_pci for devices... 4 USB Device(s) found
       scanning usb for storage devices... 1 Storage Device(s) found
Hit any key to stop autoboot:  0 
switch to partitions #0, OK
mmc0 is current device
Scanning mmc 0:1...
Found /extlinux/extlinux.conf
Retrieving file: /extlinux/extlinux.conf
2939 bytes read in 21 ms (135.7 KiB/s)
------------------------------------------------------------
1:	NixOS - Default
2:	NixOS - Configuration 471 (2021-04-12 01:41 - 21.05pre-git)
3:	NixOS - Configuration 470 (2021-04-12 01:23 - 21.05pre-git)
4:	NixOS - Configuration 469 (2021-04-08 18:43 - 21.05pre-git)
5:	NixOS - Configuration 468 (2021-04-08 18:23 - 21.05pre-git)
6:	NixOS - Configuration 467 (2021-04-06 23:40 - 21.05pre-git)
Enter choice: 1:	NixOS - Default
Retrieving file: /extlinux/../nixos/ljsv9m9mkh6py0ksxnrgd7l96ph1mng3-initrd-linux-5.11.11-initrd
8799381 bytes read in 408 ms (20.6 MiB/s)
Retrieving file: /extlinux/../nixos/7ybggvzp8p6xw8zc7q68szgmbmj0pvl1-linux-5.11.11-Image
43803136 bytes read in 1909 ms (21.9 MiB/s)
append: init=/nix/store/ryxhx9rs4zzfh9p2wq4r66fs6zrpfr0z-nixos-system-dione-21.05pre-git/init console=ttyS1,115200n8 loglevel=4
Retrieving file: /extlinux/../nixos/7ybggvzp8p6xw8zc7q68szgmbmj0pvl1-linux-5.11.11-dtbs/broadcom/bcm2711-rpi-4-b.dtb
25741 bytes read in 41 ms (612.3 KiB/s)
Moving Image from 0x80000 to 0x200000, end=2c70000
## Flattened Device Tree blob at 02e00000
   Booting using the fdt blob at 0x2e00000
   Using Device Tree in place at 0000000002e00000, end 0000000002e0948c

Starting kernel ...


<<< NixOS Stage 1 >>>

loading module btrfs...
loading module crc32c...
modprobe: FATAL: Module crc32c not found in directory /lib/modules/5.11.11
loading module dm_mod...
running udev...
Starting version 247
[    4.044699] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
starting device mapper and LVM...
Scanning for Btrfs filesystems
waiting for device /dev/disk/by-label/NIXOS to appear...[    4.481506] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
[    4.621070] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
[    4.643324] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
[    4.715873] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
[    4.878142] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock

mounting /dev/disk/by-label/NIXOS on /...

<<< NixOS Stage 2 >>>

running activation script...
setting up /etc...
starting systemd...

Welcome to NixOS 21.05 (Okapi)!

[   11.595257] systemd[1]: postgresqlBackup-hass.timer: Timer unit lacks value setting. Refusing.
[  OK  ] Created slice system-getty.slice.
[  OK  ] Created slice system-modprobe.slice.
[  OK  ] Created slice system-serial\x2dgetty.slice.
[  OK  ] Created slice system-systemd\x2dfsck.slice.
[  OK  ] Created slice User and Session Slice.
[  OK  ] Started Dispatch Password …ts to Console Directory Watch.
[  OK  ] Started Forward Password R…uests to Wall Directory Watch.
[  OK  ] Reached target Local Encrypted Volumes.
[  OK  ] Reached target Containers.
[  OK  ] Reached target Remote File Systems.
[  OK  ] Reached target Slices.
[  OK  ] Reached target Swap.
[  OK  ] Reached target System Time Synchronized.
[  OK  ] Listening on Process Core Dump Socket.
[  OK  ] Listening on Journal Audit Socket.
[  OK  ] Listening on Journal Socket (/dev/log).
[  OK  ] Listening on Journal Socket.
[  OK  ] Listening on Network Service Netlink Socket.
[  OK  ] Listening on udev Control Socket.
[  OK  ] Listening on udev Kernel Socket.
         Mounting Huge Pages File System...
         Mounting POSIX Message Queue File System...
         Mounting Kernel Debug File System...
         Starting Create list of st…odes for the current kernel...
         Starting Load Kernel Module configfs...
         Starting Load Kernel Module drm...
         Starting Load Kernel Module fuse...
         Starting Journal Service...
         Starting Load Kernel Modules...
         Starting Remount Root and Kernel File Systems...
         Starting Coldplug All udev Devices...
[  OK  ] Mounted Huge Pages File System.
[  OK  ] Mounted POSIX Message Queue File System.
[  OK  ] Mounted Kernel Debug File System.
[  OK  ] Finished Create list of st… nodes for the current kernel.
[  OK  ] Finished Load Kernel Module configfs.
[  OK  ] Finished Load Kernel Module drm.
[  OK  ] Finished Load Kernel Module fuse.
[  OK  ] Finished Remount Root and Kernel File Systems.
[  OK  ] Started Journal Service.
         Mounting FUSE Control File System...
         Mounting Kernel Configuration File System...
         Starting Flush Journal to Persistent Storage...
         Starting Load/Save Random Seed...
         Starting Create Static Device Nodes in /dev...
[  OK  ] Mounted FUSE Control File System.
[  OK  ] Mounted Kernel Configuration File System.
[  OK  ] Finished Load/Save Random Seed.
[  OK  ] Finished Create Static Device Nodes in /dev.
[  OK  ] Reached target Local File Systems (Pre).
         Starting Rule-based Manage…for Device Events and Files...
[  OK  ] Finished Load Kernel Modules.
         Starting Apply Kernel Variables...
[  OK  ] Finished Flush Journal to Persistent Storage.
[  OK  ] Finished Apply Kernel Variables.
[  OK  ] Started Rule-based Manager for Device Events and Files.
[  OK  ] Finished Coldplug All udev Devices.
[   13.843007] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
[  OK  ] Found device /dev/ttyS1.
[   13.872850] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
[   13.917454] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
[  OK  ] Found device /dev/disk/by-label/FIRMWARE.
        [   14.014862] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
 Starting File System Check…/dev/disk/by-label/FIRMWARE...
[   14.063568] [drm:vc5_hdmi_init_resources [vc4]] *ERROR* Failed to get HDMI state machine clock
[   14.142417] debugfs: Directory 'fef00700.hdmi' with parent 'vc4-hdmi-0' already present!
[   14.157730] debugfs: Directory 'fef05700.hdmi' with parent 'vc4-hdmi-1' already present!
��`�:�i+73�i�.
�[�۽��-@�i���(�SKI1��min+��E`�:�J�ӭ�H7+���`�:�Kb��i!I��F�ԴTR��Z�@�����7K��E`���+l���7+���`�:�IA*a����Z���I2����z�Aj
�iZ���i�:�IxXl]�B�Zj�I�@FU4@�O� i�KI7K���`�:I%�ZZr� i4�DU���`�:�J�ӭ
                              ��%�eo�i��i�:�IxXl]z��ȵ�Zj�1v���eo+�HKb��(�S
�┬Z�E◆�:I%�Z�X��V����◆�Z�─$[�)�⎺+���◆�:�J�ӭ]��"B.��┴Z�@�␋▒��I≥��]7K��E◆�:I%�Z��◆�#��7+��E◆�:I%�Z�R�������◆�:�K␉����+�����Z���◆�:�K␉���≠%��I���Z���◆���S┌���I◆IM����◆�:I%�Z���▒
                                                                                                                   �����◆��@IA*▒���P���◆�:�J"I3�␋3"+␊
                                                                                                                                                     �Z%�@�␋▒���␋�Z
                                                                                                                                                                   ��◆��D��␋�Z�@I]�Z�I֮њ�Z*@I]�Z:�B�P����I�@I]�ZZ�\��⎺K���◆�:�K␉��$���њ�Z���◆�:I%�ZZ�\��⎺���E◆��@IA*▒����Z���◆�:�J�ӭ��␤A��@I]�Z�A���I�@�␋▒���%�	�⎺K�@I]�ZZ5�$��I�@I]�Z��R�␋Z*�E◆��D*┌�␋·�>����[���◆�:I%�Z�·IU├�R2��␋�Z�@I]�Z���I�@I]�Z��T␍�7K�@I]�ZZ�Z��7K��E◆��D�␉���⎺+���◆�:�K␉���E�[�Z���◆�:I%�Z:7*��E◆��$*┌��)#7�└+���◆�:�J�ӭ�5�����◆�:I%�Z�A�����◆�:�J�ӭ�A�����◆�:I%�ZZI␋	�����◆�:I%�Z���·	H�Z���◆�:I%�ZZ␋$DM�Z���◆�Z�^␋B␋┼+��┌+����H���U �A°����
```
Either way, it boots. Can you rebase this change, so we can merge it in time for 21.05 and update the docs, so RPi4 users can migrate to mainline?

Broken serial log disappears after blacklisting `vc4` kmod.
