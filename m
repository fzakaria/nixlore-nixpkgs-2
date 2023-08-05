From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Importing the virtualisation/qemu-vm.nix module should not change the location that GRUB wants to put itself.
Date: Sat, 05 Aug 2023 23:16:14 +0000
Message-ID: <247413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247413
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a UEFI system which uses the GRUB and ``boot.loader.grub.useOSProber = true;`` and ``  boot.loader.grub.devices = [ "nodev" ];`` (/boot partition is the EFI system vfat partition).
2. Use ``imports = [ (modulesPath + "/virtualisation/qemu-vm.nix")]`` in your configuration somewhere as adapted from https://nixos.wiki/wiki/NixOS:nixos-rebuild_build-vm
4. run ``nixos-rebuild switch`` on the result.
5. See this error.

```
$ sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- /nix/store/v5zjv172xy484z0wamjr9mvr8arrvyx4-nixos-system-thinknix512-23.05.20230801.bd836ac/bin/switch-to-configuration switch
updating GRUB 2 menu...
Warning: os-prober will be executed to detect other bootable partitions.
Its output will be used to detect bootable binaries on them and create new boot entries.
lsblk: /dev/mapper/no*[0-9]: not a block device
lsblk: /dev/mapper/raid*[0-9]: not a block device
lsblk: /dev/mapper/disks*[0-9]: not a block device
Found Windows Boot Manager on /dev/nvme0n1p1@/efi/Microsoft/Boot/bootmgfw.efi
installing the GRUB 2 boot loader on /dev/vda...
Installing for i386-pc platform.
/nix/store/5lkkq55zivzic7wqk3cv5a35303f9x1d-grub-2.06/sbin/grub-install: error: cannot find a GRUB drive for /dev/vda.  Check your device.map.
/nix/store/b4piv0bdvq3j7vz2k313h702fkps6ir7-install-grub.pl: installation of GRUB on /dev/vda failed: Inappropriate ioctl for device
warning: error(s) occurred while switching to the new configuration
```
Removing the import causes GRUB to install itself properly onto "nodev" (the EFI system partition).

### Expected behavior
Importing the virtualisation/qemu-vm.nix module should not change the location that GRUB wants to put itself.


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230801.bd836ac`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos-23.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247413
