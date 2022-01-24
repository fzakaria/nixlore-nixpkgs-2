From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 12:42:14 +0000
Message-ID: <156503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

 - Undocumented options are bad, even more so when they're important ones like `toplevel`
 - [Bad error message](https://github.com/NixOS/nixpkgs/issues/156373)

This is the successor of https://github.com/NixOS/nixpkgs/pull/155883

Things done:
 - add temporary helper function
 - add `types.unique { message } type`
 - make `system.build.toplevel` non-internal
 - use `types.unique` to improve error message:

Original error:
```
building the system configuration...
error: The option `system.build.installBootLoader' is defined multiple times.
       Definition values:
       - In `nixos/modules/system/boot/loader/grub/grub.nix': <derivation /nix/store/v1yj7wffg4q1mqk8rahsq5pgvq1jagn8-install-grub.sh.drv>
       - In `nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix': <derivation /nix/store/kzmd23ma820f3kxx6sylnkc2yfa348cm-systemd-boot.drv>
```
New error:
```
nix-repl> (nixos { fileSystems."/".device = "x"; boot.loader.grub.devices = ["/dev/x"]; boot.loader.systemd-boot.enable = true; boot.loader.grub.enable = true; }).config.system.build.installBootLoader
error: The option `system.build.installBootLoader' is defined multiple times.
       Only one bootloader can be enabled at a time. This requirement has not
       been checked until NixOS 22.05. Earlier versions defaulted to the last
       definition. Change your configuration to enable only one bootloader.

       Definition values:
       - In `nixos/modules/system/boot/loader/grub/grub.nix': <derivation /nix/store/v1yj7wffg4q1mqk8rahsq5pgvq1jagn8-install-grub.sh.drv>
       - In `nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix': <derivation /nix/store/kzmd23ma820f3kxx6sylnkc2yfa348cm-systemd-boot.drv>
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [x]  **manually checked nixosTests.nginx drv hash unchanged, manually tested the error**
  - [ ] automated
    - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
    - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
    - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156503
base-commit: ebc494b197d2ec86a9ff2423a32a305d1e9498b5
