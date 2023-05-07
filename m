From: "elmarx" <elmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] OrangePi r1 plus lts
Date: Sun, 07 May 2023 06:02:33 +0000
Message-ID: <230452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds support for the Bootloader u-boot for the [OrangePi R1 Plus LTS](http://www.orangepi.org/html/hardWare/computerAndMicrocontrollers/details/orange-pi-R1-Plus-LTS.html). I built it mainly by dissecting the armbian build for this board. References are in the code as comments.

Since it requires some rockchip-specific tools only available in rockchip's forked u-boot repository… I added another packages, ubootRockipTools, I hope that's okay to do both in one PR, otherwise let me know, and I'll split it.

###### POC, Nixos on OrangePi R1 Plus LTS

[Support for OrangePi R1 Plus LTS landed in upstream linux](https://github.com/torvalds/linux/commit/387b3bbac5ea6a0a105d685237f033ffe0f184f1), should be released with 6.4.
So once the generic arm-images for nixos includes a kernel with that version/commit, creating a nixos-image should be as easy as for other boards.

In the meantime, building a custom kernel is required, but the OrangePI R1 Plus LTS just booted that way ;)
```
{ pkgs, ... }: {
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-aarch64.nix>
  ];

  # disable zfs — not required and broken for 6.3
  nixpkgs.overlays = [
    (final: super: {
      zfs = super.zfs.overrideAttrs (_: {
        meta.platforms = [ ];
      });
    })
  ];

  boot.kernelPackages = pkgs.linuxPackages_testing;

  nixpkgs.config.allowUnfree = true;

  networking.hostName = "orangepi-r1-plus-lts";

  sdImage.compressImage = false;
  sdImage.postBuildCommands = ''
    dd if=${pkgs.ubootOrangePiR1PlusLts}/idbloader.img of=$img conv=fsync,notrunc bs=512 seek=64
    dd if=${pkgs.ubootOrangePiR1PlusLts}/u-boot.img of=$img conv=fsync,notrunc bs=512 seek=16384
    dd if=${pkgs.ubootOrangePiR1PlusLts}/trust.img of=$bin conv=fsync,notrunc bs=512 seek=24576
  '';

  services.openssh.enable = true;

  # put your own configuration here, for example ssh keys:
  users.users.root.openssh.authorizedKeys.keys = [
    $YOUR_SSH_KEY
  ];
}

```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230452
base-commit: 539e08e12a1a96a0513d71694a2acc8574f9984e
