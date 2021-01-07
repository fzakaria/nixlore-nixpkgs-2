From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Thu, 07 Jan 2021 11:28:38 +0000
Message-ID: <97883.c756059726@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-756059726
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[nixos.sd_image_raspberrypi4.aarch64-linux](https://hydra.nixos.org/build/134532640) does not boot on my rpi4 8g:
```
PM_RSTS: 0x00000020
RPi: BOOTLOADER release VERSION:45291ce6 DATE: Jul 16 2020 TIME: 16:15:51 BOOTMODE: 0x00000006 part: 0 BUILD_TIMESTAMP=1594912546 0x53eb7634 0x00d03114
uSD voltage 3.3V
Initialising SDRAM 'Micron' 32Gb x2 total-size: 64 Gbit 3200
Boot mode: SD (01) order f4
SD HOST: 250000000 CTL0: 0x00000000 BUS: 100000 Hz actual: 100000 HZ div: 2500 (1250) status: 0x1fff0000 delay: 1080
SD HOST: 250000000 CTL0: 0x00000f00 BUS: 100000 Hz actual: 100000 HZ div: 2500 (1250) status: 0x1fff0000 delay: 1080
CID: 0002544d53413332472425f51c0100fc
CSD: 400e00325b590000e74f7f800a400000
SD: bus-width: 4 spec: 2 SCR: 0x02358003 0x01000000
SD HOST: 250000000 CTL0: 0x00000f04 BUS: 50000000 Hz actual: 41666666 HZ div: 6 (3) status: 0x1fff0000 delay: 2
MBR: 0x00004000,   61440 type: 0x0b
MBR: 0x00013000, 5351024 type: 0x83
MBR: 0x00000000,       0 type: 0x00
MBR: 0x00000000,       0 type: 0x00
lba: 16384 oem: 'mkfs.fat' volume: '  V       ^ '
rsc 4 fat-sectors 60 c-count 15321 c-size 4 r-dir 1 r-sec 32
PM_RSTS: 0x00000020
Partition: 0
lba: 16384 oem: 'mkfs.fat' volume: '  V       ^ '
rsc 4 fat-sectors 60 c-count 15321 c-size 4 r-dir 1 r-sec 32
Read config.txt bytes      650 hnd 0x00000035 hash '56f54a69c71c5a3c'
recover4.elf not found (6)
recovery.elf not found (6)
Read start4.elf bytes  2213312 hnd 0x000005f2 hash '19bbfbc3ec1da69d'
Read fixup4.dat bytes     5428 hnd 0x0000003a hash '5481e23d9a139ecb'
0x00d03114 0x00000000 0x0000003f
MEM GPU: 76 ARM: 948 TOTAL: 1024
Starting start4.elf @ 0xfec00200 partition 0


U-Boot 2020.10 (Oct 05 2020 - 15:15:32 +0000)

DRAM:  7.9 GiB
RPI 4 Model B (0xd03114)
MMC:   mmcnr@7e300000: 1, emmc2@7e340000: 0
Loading Environment from FAT... *** Warning - bad CRC, using default environment

In:    serial
Out:   serial
Err:   serial
Net:   eth0: ethernet@7d580000
PCIe BRCM: link up, 5.0 Gbps x1 (SSC)
starting USB...
Bus xhci_pci: probe failed, error -110
No working controllers found
Hit any key to stop autoboot:  0
switch to partitions #0, OK
mmc0 is current device
Scanning mmc 0:2...
Found /boot/extlinux/extlinux.conf
Retrieving file: /boot/extlinux/extlinux.conf
829 bytes read in 18 ms (44.9 KiB/s)
1:      NixOS - Default
Retrieving file: /boot/extlinux/../nixos/lsj0ndrcb660zp76nfwbwrwbl3ccb533-initrd-linux-5.4.79-1.20201201-initrd
8195099 bytes read in 367 ms (21.3 MiB/s)
Retrieving file: /boot/extlinux/../nixos/vw8c6pmm21rqyi78zmrb9r00x493n6a2-linux-5.4.79-1.20201201-Image
"Synchronous Abort" handler, esr 0x96000004
elr: 00000000000a2dac lr : 00000000000a2de8 (reloc)
elr: 000000003b37bdac lr : 000000003b37bde8
x0 : ffffffffffffffe0 x1 : 0000000000000000
x2 : 000000003af54e50 x3 : 0000000000000015
x4 : b900001f58000540 x5 : 0000000000000015
x6 : 000000003b3d3118 x7 : 000000003b3d3118
x8 : 0000000000000001 x9 : 0000000000000008
x10: 0000000000000006 x11: 000000003af6c820
x12: 000000000002ef90 x13: 0000000000000001
x14: 0000000000080000 x15: 000000003af48fd0
x16: 000000003b385128 x17: 0000000000000000
x18: 000000003af54d90 x19: 0000000000000000
x20: 0000000000001d28 x21: 0000000000000006
x22: 0000000000000000 x23: 000000003af46248
x24: 000000003b3bb720 x25: 0000000000000eda
x26: 0000000000000000 x27: 000000003b3ec348
x28: 000000000001a268 x29: 000000003af461c0

Code: eb02003f 54000061 d2800000 d65f03c0 (f9400401)
Resetting CPU ...

resetting ...
```

Edit: fixed by including these lines to config:
```nix
{
  boot.kernelParams = [
    # hangs on "Starting kernel ..." without this
    "coherent_pool=1M 8250.nr_uarts=1 snd_bcm2835.enable_compat_alsa=0 snd_bcm2835.enable_hdmi=1 snd_bcm2835.enable_headphones=1 bcm2708_fb.fbwidth=0 bcm2708_fb.fbheight=0 bcm2708_fb.fbswap=1 smsc95xx.macaddr=DC:A6:32:BB:43:C3 vc_mem.mem_base=0x3ec00000 vc_mem.mem_size=0x4000000"
  ];

  nixpkgs.overlays = [
    (self: super:
    {
      # downgrade u-boot to fix "Synchronous Abort"
      ubootRaspberryPi4_64bit = super.buildUBoot rec {
        defconfig = "rpi_4_defconfig";
        extraMeta.platforms = [ "aarch64-linux" ];
        filesToInstall = [ "u-boot.bin" ];
        version = "2020.07";
        src = super.fetchurl {
          url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${version}.tar.bz2";
          sha256 = "0sjzy262x93aaqd6z24ziaq19xjjjk5f577ivf768vmvwsgbzxf1";
        };
      };
    })
  ];
}
```
