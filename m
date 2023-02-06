From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Mon, 06 Feb 2023 13:22:57 +0000
Message-ID: <214871.c1419075335@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1419075335
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fresh out of the box, bought 3 months ago, would surprise me, but will do anyways, thx! Just to reiterate in case of bad wording from me: No space is actually full... I can still write files, upload to Nextcloud l, etc.

BTW, I would also check whether the motherboard has any BIOS updates, just in case.

Also, don't forget the `zpool set failmode=panic rpool` (and the same for bpool). If this causes your system to crash, it would be the smoking gun that something is wrong with I/O in your system, which I suspect might be the case.

> I'm a complete Nix noob and went with the most official documentation I could find. If there is another way to configure ZFS Mirror boot drives (including EFI being mirrored by a cp command) with encrypted root, then pls link it and I'll try that instead. I'm in love with the idea of declarative way of configuring a system and really want to make NixOS work.

For reference, this is the configuration I've been using for ZFS mirrored boot drives with encrypted root. It uses LUKS for encryption (rather than ZFS encryption) and keeps the GRUB EFI loader installed on the UEFI partitions of both SSDs (with the remaining boot files, such as kernels, initrds and grub config in the `bpool` ZFS pool):
```Nix
{ config, pkgs, ... }:

{
 boot = {
    loader = {
      grub = {
        enable = true;
        version = 2;
        efiSupport = true;
        efiInstallAsRemovable = true;
        zfsSupport = true;
        mirroredBoots = [
          { devices = [ "nodev" ]; path = "/boot"; efiSysMountPoint = "/uefi0"; }
          { devices = [ "nodev" ]; path = "/boot"; efiSysMountPoint = "/uefi1"; }
        ];
      };
      efi = {
        canTouchEfiVariables = false;
        efiSysMountPoint = "/uefi0";
      };
    };
    initrd = {

      #(...)

      luks.devices = {
        # These are the UUIDs of the LUKS partitions where the root ZFS pool is stored
        dec_rpool0 = { device = "/dev/disk/by-uuid/e4dd6bcf-01d7-4ace-b8ff-490bfb678ca5"; allowDiscards = true; bypassWorkqueues = true; };
        dec_rpool1 = { device = "/dev/disk/by-uuid/dbf90988-93f1-4f73-8757-cace0bb377eb"; allowDiscards = true; bypassWorkqueues = true; };

        # (...)
      };
    };
  };

  fileSystems = {
    "/" = {
      device = "rpool";
      fsType = "zfs";
      options = [ "noatime" "nodiratime" ];
    };

    "/uefi0" = {
      device = "/dev/disk/by-uuid/39D6-67CE";
      fsType = "vfat";
      options = [ "noatime" "nodiratime" "umask=077" ];
    };

    "/uefi1" = {
      device = "/dev/disk/by-uuid/3A15-C7E2";
      fsType = "vfat";
      options = [ "noatime" "nodiratime" "umask=077" ];
    };

    "/boot" = {
      device = "bpool";
      fsType = "zfs";
      options = [ "noatime" "nodiratime" ];
    };

    # This one is optional, it's just an example of how to add a ZFS filesystem to your config
    "/home" = {
      device = "rpool/home";
      fsType = "zfs";
      options = [ "noatime" "nodiratime" ];
    };

    # (...)
  };

  services.zfs.autoScrub = {
    enable = true;
    interval = "Sun, 03:00";
    pools = [ "bpool" "rpool" ];
  };
}
```
Note that this configuration is for a machine which exclusively uses NixOS, so with this config I don't have to worry about adding/removing EFI entries for NixOS, I simply configure the BIOS to boot from the default EFI boot entries for the hard disks, which boots from the `EFI/Boot/bootx64.efi` file on the UEFI partition. That said, a similar configuration can probably also be used with other OSes if you add GRUB entries to boot them (that's what I do on my laptop, which can also boot Windows via GRUB).

The `bpool` ZFS pool should have been created with `-o compatibility=grub2`, so that GRUB can access it without any issues.

Also, to use the above config without any issues I also made sure to do `zfs set mountpoint=legacy <filesystem>` on *all* ZFS filesystems (including the default ones that are created when you create the ZFS pools and also those that I have created manually) and let NixOS/systemd manage them instead (using the `fileSystems` configuration entries). This should prevent issues with systemd and ZFS fighting about who gets to mount/unmount filesystems.
