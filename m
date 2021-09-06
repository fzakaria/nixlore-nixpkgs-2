From: "cherusk" <cherusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: option boot.loader.grub.memtest86.enable not taking effect for iso image builds
Date: Mon, 06 Sep 2021 12:20:32 +0000
Message-ID: <136891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136891
X-GitHub-Login: cherusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The nixos option  boot.loader.grub.memtest86.enable is not taking effect for iso-image.nix builds. No entries for passmark memtest86 can be created. That's because the iso-image.nix assembles it's own grub2 configuration based on isolinux.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build the iso image along `nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=configuration.nix` for following minimalistic configuration:
```
{ config, lib, pkgs, ...  }: {

  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
    # Provide an initial copy of the NixOS channel so that the user
    # doesn't need to run "nix-channel --update" first.
    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
  ];

  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      grub.enable = true;
      # Memtest
      grub = {
        efiSupport = true; # UEFI boot necessary for passmark MemTest86
        memtest86.enable = true;
        extraEntriesBeforeNixOS = true;
      };
    };
  };
  nixpkgs.config.allowUnfree = true; # for passmark MemTest86 to be available
}
```
2. boot the resulting iso image in efi mode on some according machine
3. verfiy no passmark memtest86 boot entry available

### Expected behavior
The option boot.loader.grub.memtest86.enable works as documented for any form of bootable media created with nixos-generators.

### Additional context
Essentially, we'd only need another entry along the lines of the memtest86+ custom iso entry  replicating the behaviour of [2] added to the iso-image.nix. That has to be in EFI boot partitions, but iso-images are default EFI bootable hence that shouldn't pose a major difficulty.
[1] https://github.com/NixOS/nixpkgs/blob/7e9b0dff974c89e070da1ad85713ff3c20b0ca97/nixos/modules/installer/cd-dvd/iso-image.nix#L163
[2] https://github.com/NixOS/nixpkgs/blob/863e6e8820ac213ab1baf14d7cb408d599bd359f/nixos/modules/system/boot/loader/grub/memtest.nix#L92

### Notify maintainers
@samueldr
@edolstra

### Metadata
The case for latest 21.05

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
installer
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136891
