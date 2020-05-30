From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UEFI partition not being recognized
Date: Sat, 30 May 2020 06:17:40 +0000
Message-ID: <89201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89201
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I installed nixos from a nixos live usb, but while I can boot with `refind` I do not see the drive being recognized as bootable when in _UEFI_ mode and when looking in _LEGACY_ mode I do see the drive, but trying to boot from it just tells me that there isn't anything bootable on it.

**To Reproduce**

1. I partitioned my drive pretty much exactly as described here https://nixos.org/nixos/manual/index.html#sec-installation-partitioning-UEFI except with a 21GiB big swap partition
2. I formatted my drive just as described in the manual, but formatted my main partition with btrfs
3. then after mounting /`dev/sda1` to `/mnt` and  /`dev/sda3` to `/mnt/boot`
I created the config, installed nixos and rebooted

```nix
{
 boot.loader = {
    efi = {
      canTouchEfiVariables = false;
      efiSysMountPoint = "/boot";
    };
    grub = {
      devices = [ "nodev" ];
      efiSupport = true;
      efiInstallAsRemovable = true;
      enable = true;
      version = 2;
      useOSProber = true;
    };
  };
}
```
I tried this with `efiInstallAsRemovable` and `canTouchEfiVariables` inversed.
also tried to just enable `systemd-boot`

**Expected behavior**
After rebooting I expected to be able to see my drive as a bootable UEFI option so that I could boot into grub. 

**Additional context**
```console
$ parted -l
Model: ATA Samsung SSD 840 (scsi)
Disk /dev/sda: 250GB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags: 

Number  Start   End    Size    File system     Name     Flags
 3      1049kB  537MB  536MB   fat32           ESP      boot, esp
 1      537MB   228GB  227GB   btrfs           primary
 2      228GB   250GB  22.5GB  linux-swap(v1)  primary

Model: SanDisk Ultra (scsi)
Disk /dev/sde: 123GB
Sector size (logical/physical): 512B/512B
Partition Table: msdos
Disk Flags: 

Number  Start   End    Size   Type     File system  Flags
 1      1049kB  123GB  123GB  primary  fat32        boot, lba


Model: Unknown (unknown)
Disk /dev/nvme0n1: 500GB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags: 

Number  Start   End    Size    File system  Name                          Flags
 1      1049kB  524MB  523MB   ntfs         Basic data partition          hidden, diag
 2      524MB   628MB  104MB   fat32        EFI system partition          boot, esp
 3      628MB   645MB  16.8MB               Microsoft reserved partition  msftres
 4      645MB   500GB  499GB   ntfs         Basic data partition          msftdata
```

```console
$ efibootmgr
BootCurrent: 000B
Timeout: 1 seconds
BootOrder: 000B,0000,000C,0001,000A
Boot0000* Windows Boot Manager
Boot0001  Hard Drive
Boot000A  USB HDD
Boot000B* UEFI: SanDisk, Partition 1
Boot000C* UEFI OS
```

```console
$ tree /boot/
/boot/
├── background.png
├── converted-font.pf2
├── EFI
│   ├── BOOT
│   │   └── BOOTX64.EFI
│   └── NixOS-boot
│       └── grubx64.efi
├── grub
...
└── kernels
    ├── 0gc2g4qpcn2j1dn9wx8cx8bhmhgvvjf9-initrd-linux-5.4.43-initrd
    ├── 502dhxra32pxv99zm63m2si006bdaijc-linux-4.19.109-bzImage
    ├── 53kc0vjz3k2bgjc9r3s68ahf2sq3iz2a-linux-5.4.43-bzImage
    ├── 8rmx08mydlsrf642bjbnyarsrpa3rlha-initrd-linux-4.19.116-initrd
    ├── i4p5rdm7r61lmag0gcqzy5chds8f8wqm-linux-4.19.116-bzImage
    └── i6c40pa3n5nikhh7j0rjpa2knwak4ykc-initrd-linux-4.19.109-initrd

8 directories, 326 files
```

and with `canTouchEfiVariables`:

```console
$ efibootmgr
BootCurrent: 000E
Timeout: 1 seconds
BootOrder: 000E,0000,000C,0002,0001,000D
Boot0000* Windows Boot Manager
Boot0001  Hard Drive
Boot0002* NixOS-boot
Boot000C* UEFI OS
Boot000D  USB HDD
Boot000E* UEFI: SanDisk, Partition 1
```

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.03.2015.e7752db2fb6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2015.e7752db2fb6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89201
