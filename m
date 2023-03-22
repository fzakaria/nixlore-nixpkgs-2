From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GRUB install fails with aarch64-efi target
Date: Wed, 22 Mar 2023 07:44:09 +0000
Message-ID: <222491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GRUB fails to install EFI bootloader on an aarch64-efi target:
```
# nixos-install --root /mnt
Died at /nix/store/ids166d0qf8k4s7clmwzbba2ml4ysxik-install-grub.pl line 608.
```
Due to [this line](https://github.com/NixOS/nixpkgs/blob/1594660ef26db2424ca58a3ffc1831c3640776c8/nixos/modules/system/boot/loader/grub/install-grub.pl):
``` perl
        if (($grubTarget eq "") || ($grubTargetEfi eq "")) { die }
```

Reported by [onsails](https://github.com/openzfs/openzfs-docs/issues/337#issuecomment-1213362535) originally in openzfs-docs repo. In the [Root on ZFS guide](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html) I had written, I have to use [a patched GRUB configuration module](https://github.com/ne9z/dotfiles-flake/blob/4bdf7b650e4e4af9cda1e2750746a0eb2d3ee661/modules/boot/grub-for-arm64/install-grub.pl#L610) to let GRUB install correctly:
``` perl
        if (($grubTarget eq "") || ($grubTargetEfi eq "")) { return "both" }
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot your ARM64 board with Tow-Boot.
2. Install NixOS with GRUB and EFI support.
3. ``nixos-install`` dies on the perl script.

### Expected behavior
GRUB installs correctly for aarch64-efi target.

### Notify maintainers

@samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222491
