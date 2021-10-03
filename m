From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: increase rpi kernel size patch
Date: Sun, 03 Oct 2021 16:25:04 +0000
Message-ID: <139825.c932982900@nixpkgs.nixlore.dev>
In-Reply-To: <139825@nixpkgs.nixlore.dev>
References: <139825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139825#issuecomment-932982900
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed booting my RPi4 after an upgrade to kernel 5.14 broke the boot.

Error looks like so:

```
U-Boot 2021.04 (Apr 05 2021 - 15:03:29 +0000)

DRAM:  3.9 GiB
RPI 4 Model B (0xc03111)
MMC:   mmcnr@7e300000: 1, emmc2@7e340000: 0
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
scanning bus xhci_pci for devices... Sorry, protocol 2 not yet supported.
5 USB Device(s) found
       scanning usb for storage devices... 1 Storage Device(s) found
Hit any key to stop autoboot:  0 
switch to partitions #0, OK
mmc0 is current device
Scanning mmc 0:1...
Found /extlinux/extlinux.conf
Retrieving file: /extlinux/extlinux.conf
2816 bytes read in 21 ms (130.9 KiB/s)
------------------------------------------------------------
1:	NixOS - Default
2:	NixOS - Configuration 626 (2021-10-03 16:30 - 21.11pre-git)
3:	NixOS - Configuration 625 (2021-09-21 05:15 - 21.11pre-git)
4:	NixOS - Configuration 624 (2021-09-21 05:13 - 21.11pre-git)
5:	NixOS - Configuration 623 (2021-09-21 04:28 - 21.11pre-git)
6:	NixOS - Configuration 622 (2021-09-16 05:24 - 21.11pre-git)
Enter choice: 1:	NixOS - Default
Retrieving file: /extlinux/../nixos/gnvsff3y8xiq4zjdrl4pwzjnf20f6pfg-initrd-linux-5.14.9-initrd
9971664 bytes read in 457 ms (20.8 MiB/s)
Retrieving file: /extlinux/../nixos/f3y00llkbcj4skgn7biqy1nciy3rlnws-linux-5.14.9-Image
45439488 bytes read in 1985 ms (21.8 MiB/s)
append: init=/nix/store/ida56m4p6kmf5hnq88q347242vrh8c4h-nixos-system-dione-21.11pre-git/init console=ttyS1,115200n8 loglevel=4
Retrieving file: /extlinux/../nixos/f3y00llkbcj4skgn7biqy1nciy3rlnws-linux-5.14.9-dtbs/broadcom/bcm2711-rpi-4-b.dtb
26385 bytes read in 40 ms (643.6 KiB/s)
Moving Image from 0x80000 to 0x200000, end=2e00000
## Flattened Device Tree blob at 02e00000
   Booting using the fdt blob at 0x2e00000
ERROR: FDT image overlaps OS image (OS=0x200000..0x2e00000)
2:	NixOS - Configuration 626 (2021-10-03 16:30 - 21.11pre-git)
Retrieving file: /extlinux/../nixos/gnvsff3y8xiq4zjdrl4pwzjnf20f6pfg-initrd-linux-5.14.9-initrd
9971664 bytes read in 456 ms (20.9 MiB/s)
Retrieving file: /extlinux/../nixos/f3y00llkbcj4skgn7biqy1nciy3rlnws-linux-5.14.9-Image
45439488 bytes read in 1985 ms (21.8 MiB/s)
append: init=/nix/store/ida56m4p6kmf5hnq88q347242vrh8c4h-nixos-system-dione-21.11pre-git/init console=ttyS1,115200n8 loglevel=4
Retrieving file: /extlinux/../nixos/f3y00llkbcj4skgn7biqy1nciy3rlnws-linux-5.14.9-dtbs/broadcom/bcm2711-rpi-4-b.dtb
26385 bytes read in 41 ms (627.9 KiB/s)
Moving Image from 0x80000 to 0x200000, end=2e00000
## Flattened Device Tree blob at 02e00000
   Booting using the fdt blob at 0x2e00000
ERROR: FDT image overlaps OS image (OS=0x200000..0x2e00000)
3:	NixOS - Configuration 625 (2021-09-21 05:15 - 21.11pre-git)
Retrieving file: /extlinux/../nixos/1rkhivc32jl0zvl61md89bb4whv2ikmv-initrd-linux-5.14.3-initrd
8645773 bytes read in 417 ms (19.8 MiB/s)
Retrieving file: /extlinux/../nixos/ilcfy4bi8zdkinfrhn28fxiqnxhvrwr9-linux-5.14.3-Image
45447680 bytes read in 2010 ms (21.6 MiB/s)
append: init=/nix/store/zdgkaq6q76fx83zg4bwjili9a7kli6sm-nixos-system-dione-21.11pre-git/init console=ttyS1,115200n8 loglevel=4
Retrieving file: /extlinux/../nixos/ilcfy4bi8zdkinfrhn28fxiqnxhvrwr9-linux-5.14.3-dtbs/broadcom/bcm2711-rpi-4-b.dtb
26385 bytes read in 41 ms (627.9 KiB/s)
Moving Image from 0x80000 to 0x200000, end=2e00000
## Flattened Device Tree blob at 02e00000
   Booting using the fdt blob at 0x2e00000
ERROR: FDT image overlaps OS image (OS=0x200000..0x2e00000)
4:	NixOS - Configuration 624 (2021-09-21 05:13 - 21.11pre-git)
Retrieving file: /extlinux/../nixos/1rkhivc32jl0zvl61md89bb4whv2ikmv-initrd-linux-5.14.3-initrd
8645773 bytes read in 419 ms (19.7 MiB/s)
Retrieving file: /extlinux/../nixos/ilcfy4bi8zdkinfrhn28fxiqnxhvrwr9-linux-5.14.3-Image
45447680 bytes read in 2008 ms (21.6 MiB/s)
append: init=/nix/store/h9qwfvf36ngr0xhfd6a0p5h84s1bvrf4-nixos-system-dione-21.11pre-git/init console=ttyS1,115200n8 loglevel=4
Retrieving file: /extlinux/../nixos/ilcfy4bi8zdkinfrhn28fxiqnxhvrwr9-linux-5.14.3-dtbs/broadcom/bcm2711-rpi-4-b.dtb
26385 bytes read in 41 ms (627.9 KiB/s)
Moving Image from 0x80000 to 0x200000, end=2e00000
## Flattened Device Tree blob at 02e00000
   Booting using the fdt blob at 0x2e00000
ERROR: FDT image overlaps OS image (OS=0x200000..0x2e00000)
5:	NixOS - Configuration 623 (2021-09-21 04:28 - 21.11pre-git)
Retrieving file: /extlinux/../nixos/1rkhivc32jl0zvl61md89bb4whv2ikmv-initrd-linux-5.14.3-initrd
8645773 bytes read in 417 ms (19.8 MiB/s)
Retrieving file: /extlinux/../nixos/ilcfy4bi8zdkinfrhn28fxiqnxhvrwr9-linux-5.14.3-Image
45447680 bytes read in 2010 ms (21.6 MiB/s)
append: init=/nix/store/425lpxsy5lxdbx6zq3wvcwsg4661cn0z-nixos-system-dione-21.11pre-git/init console=ttyS1,115200n8 loglevel=4
Retrieving file: /extlinux/../nixos/ilcfy4bi8zdkinfrhn28fxiqnxhvrwr9-linux-5.14.3-dtbs/broadcom/bcm2711-rpi-4-b.dtb
26385 bytes read in 41 ms (627.9 KiB/s)
Moving Image from 0x80000 to 0x200000, end=2e00000
## Flattened Device Tree blob at 02e00000
   Booting using the fdt blob at 0x2e00000
ERROR: FDT image overlaps OS image (OS=0x200000..0x2e00000)
6:	NixOS - Configuration 622 (2021-09-16 05:24 - 21.11pre-git)
Retrieving file: /extlinux/../nixos/1rkhivc32jl0zvl61md89bb4whv2ikmv-initrd-linux-5.14.3-initrd
8645773 bytes read in 417 ms (19.8 MiB/s)
Retrieving file: /extlinux/../nixos/ilcfy4bi8zdkinfrhn28fxiqnxhvrwr9-linux-5.14.3-Image
45447680 bytes read in 2010 ms (21.6 MiB/s)
append: init=/nix/store/mwhb53zlg702ardp7043jcya3zmzn6fc-nixos-system-dione-21.11pre-git/init console=ttyS1,115200n8 loglevel=4
Retrieving file: /extlinux/../nixos/ilcfy4bi8zdkinfrhn28fxiqnxhvrwr9-linux-5.14.3-dtbs/broadcom/bcm2711-rpi-4-b.dtb
26385 bytes read in 41 ms (627.9 KiB/s)
Moving Image from 0x80000 to 0x200000, end=2e00000
## Flattened Device Tree blob at 02e00000
   Booting using the fdt blob at 0x2e00000
ERROR: FDT image overlaps OS image (OS=0x200000..0x2e00000)
SCRIPT FAILED: continuing...
Card did not respond to voltage select! : -110
Scanning disk mmcnr@7e300000.blk...
Disk mmcnr@7e300000.blk not ready
Scanning disk emmc2@7e340000.blk...
Scanning disk usb_mass_storage.lun0...
** Unrecognized filesystem type **
Found 4 disks
No EFI system partition
BootOrder not defined
EFI boot manager: Cannot load any image
Card did not respond to voltage select! : -110
```
