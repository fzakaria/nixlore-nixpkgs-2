From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Sun, 20 Nov 2022 22:18:05 +0000
Message-ID: <193912.c1321258543@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912#issuecomment-1321258543
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes i have installed steam, but _sadly_ it does also work after disabling steam and doing a reboot, so it must be something else that either on the one machine of you breaks it, or fixes it on my other machine if steam is disabled.

idk if it helps to do further analyses, here is a log attacked of udevadm test for the moonlander on my current installed rules (with having no steam).

```
[root@pointalpha:~]# ls /etc/udev/rules.d/
00-path.rules               60-zvol.rules                         77-mm-broadmobi-port-types.rules  77-mm-huawei-net-port-types.rules  77-mm-telit-port-types.rules     85-nm-unmanaged.rules            98-ipv6-privacy-extensions.rules
01-md-raid-creating.rules   63-md-raid-arrays.rules               77-mm-cinterion-port-types.rules  77-mm-linktop-port-types.rules     77-mm-tplink-port-types.rules    90-libinput-fuzz-override.rules  99-ipv6-privacy-extensions.rules
10-dm.rules                 64-md-raid-assembly.rules             77-mm-dell-port-types.rules       77-mm-longcheer-port-types.rules   77-mm-ublox-port-types.rules     90-nm-thunderbolt.rules          99-local.rules
11-dm-lvm.rules             69-bcache.rules                       77-mm-dlink-port-types.rules      77-mm-mtk-port-types.rules         77-mm-x22x-port-types.rules      90-pipewire-alsa.rules
13-dm-disk.rules            69-dm-lvm.rules                       77-mm-ericsson-mbm.rules          77-mm-nokia-port-types.rules       77-mm-zte-port-types.rules       90-zfs.rules
40-usb-media-players.rules  69-libmtp.rules                       77-mm-fibocom-port-types.rules    77-mm-qcom-soc.rules               80-libinput-device-groups.rules  95-dm-notify.rules
49-libsane.rules            69-md-clustered-confirm-device.rules  77-mm-foxconn-port-types.rules    77-mm-quectel-port-types.rules     80-mm-candidate.rules            95-upower-hid.rules
50-oryx.rules               69-vdev.rules                         77-mm-gosuncn-port-types.rules    77-mm-sierra.rules                 80-udisks2.rules                 95-upower-wup.rules
50-wally.rules              70-printers.rules                     77-mm-haier-port-types.rules      77-mm-simtech-port-types.rules     84-nm-drivers.rules              97-hid2hci.rules



[root@pointalpha:~]# udevadm test $(udevadm info --query=path --name=/dev/hidraw1)
This program is for debugging only, it does not run any program
specified by a RUN key. It may show incorrect results, because
some values may be different, or not available at a simulation run.

Trying to open "/etc/udev/hwdb.bin"...
=== trie on-disk ===
tool version:          251
file size:         9986126 bytes
header size             80 bytes
strings            2444414 bytes
nodes              7541632 bytes
Load module index
Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Found container virtualization none.
Using default interface naming scheme 'v251'.
Parsed configuration file "/nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/systemd/network/99-default.link"
Created link configuration context.
Loaded timestamp for '/etc/udev/rules.d'.
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/00-path.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/01-md-raid-creating.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/10-dm.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/11-dm-lvm.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/13-dm-disk.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/40-usb-media-players.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/49-libsane.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/50-oryx.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/50-udev-default.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/50-wally.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-autosuspend.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-block.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-cdrom_id.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-drm.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-evdev.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-fido-id.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-input-id.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-persistent-alsa.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-persistent-input.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-persistent-storage-tape.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-persistent-storage.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-persistent-v4l.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-sensor.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-serial.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/60-zvol.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/63-md-raid-arrays.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/64-btrfs.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/64-md-raid-assembly.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/69-bcache.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/69-dm-lvm.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/69-libmtp.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/69-md-clustered-confirm-device.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/69-vdev.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/70-camera.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/70-joystick.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/70-memory.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/70-mouse.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/70-power-switch.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/70-printers.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/70-touchpad.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/70-uaccess.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/71-seat.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/73-seat-late.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/75-net-description.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/75-probe_mtd.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-broadmobi-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-cinterion-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-dell-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-dlink-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-ericsson-mbm.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-fibocom-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-foxconn-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-gosuncn-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-haier-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-huawei-net-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-linktop-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-longcheer-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-mtk-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-nokia-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-qcom-soc.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-quectel-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-sierra.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-simtech-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-telit-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-tplink-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-ublox-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-x22x-port-types.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/77-mm-zte-port-types.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/78-sound-card.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/80-drivers.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/80-libinput-device-groups.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/80-mm-candidate.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/80-net-setup-link.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/80-udisks2.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/81-net-dhcp.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/84-nm-drivers.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/85-nm-unmanaged.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/90-libinput-fuzz-override.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/90-nm-thunderbolt.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/90-pipewire-alsa.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/90-vconsole.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/90-zfs.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/95-dm-notify.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/95-upower-hid.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/95-upower-wup.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/97-hid2hci.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/98-ipv6-privacy-extensions.rules
Skipping empty file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/99-ipv6-privacy-extensions.rules
Reading rules file: /nix/store/bxcm605yc6rs2ix91xqf3z03hr6a6whg-udev-rules/99-local.rules
Reading rules file: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/99-systemd.rules
hidraw1: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-fido-id.rules:5 Importing properties from results of 'fido_id'
hidraw1: Starting 'fido_id'
Successfully forked off '(spawn)' as PID 15463.
hidraw1: 'fido_id'(err) 'Failed to get current device from environment: Invalid argument'
hidraw1: Process 'fido_id' failed with exit code 1.
hidraw1: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/60-fido-id.rules:5 Command "fido_id" returned 1 (error), ignoring
hidraw1: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/71-seat.rules:74 Importing properties from results of builtin command 'path_id'
hidraw1: /nix/store/q11j05nqg829dkvgc8851mscbzi2iq8n-systemd-251.7/lib/udev/rules.d/73-seat-late.rules:16 RUN 'uaccess'
hidraw1: Preserve permissions of /dev/hidraw1, uid=0, gid=0, mode=0660
hidraw1: Handling device node '/dev/hidraw1', devnum=c246:1
hidraw1: sd-device: Created db file '/run/udev/data/c246:1' for '/devices/pci0000:00/0000:00:01.2/0000:20:00.0/0000:21:08.0/0000:2a:00.1/usb1/1-2/1-2.1/1-2.1:1.0/0003:3297:1969.0009/hidraw/hidraw1'
DEVPATH=/devices/pci0000:00/0000:00:01.2/0000:20:00.0/0000:21:08.0/0000:2a:00.1/usb1/1-2/1-2.1/1-2.1:1.0/0003:3297:1969.0009/hidraw/hidraw1
DEVNAME=/dev/hidraw1
MAJOR=246
MINOR=1
ACTION=add
SUBSYSTEM=hidraw
PATH=/nix/store/bydjshrd0c275i2vcf607gcyj8n4dvqv-udev-path/bin:/nix/store/bydjshrd0c275i2vcf607gcyj8n4dvqv-udev-path/sbin
TAGS=:uaccess:seat:
CURRENT_TAGS=:uaccess:seat:
ID_PATH=pci-0000:2a:00.1-usb-0:2.1:1.0
ID_PATH_TAG=pci-0000_2a_00_1-usb-0_2_1_1_0
ID_FOR_SEAT=hidraw-pci-0000_2a_00_1-usb-0_2_1_1_0
USEC_INITIALIZED=367110399
run: 'uaccess'
Unload module index
Unloaded link configuration context.


```


Should i prepare a package update pr after the updated upstream udev rules anyways in the meantime or do you want to update this PR?
