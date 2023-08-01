From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libfprint-2-tod1-broadcom: init at 5.8.012.0
Date: Tue, 01 Aug 2023 06:07:48 +0000
Message-ID: <246503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246503
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds another driver for `libfprint-2-tod1`, which is supposed to be used as Touch OEM Drivers (TOD) package in the NixOS module `services.fprintd.tod.driver`. This enables fingerprint support for the Dell Latitude 7440 and some other notebook models.

I managed to get the driver running by supplying the needed statically linked libraries, but hit a road block when fprintd tries to load the driver's firmware:
```
○ fprintd.service - Fingerprint Authentication Daemon
     Loaded: loaded (/etc/systemd/system/fprintd.service; linked; preset: enabled)
    Drop-In: /nix/store/if17mdl7z0j9q27m36z6b0gh4jiipvp2-system-units/fprintd.service.d
             └─overrides.conf
     Active: inactive (dead)
       Docs: man:fprintd(1)

Aug 01 07:49:28 nixos systemd[1]: Starting Fingerprint Authentication Daemon...
Aug 01 07:49:28 nixos fprintd[160929]: In cvif_IsUshThere(), cv_get_ush_ver() status: (0x0)
Aug 01 07:49:28 nixos fprintd[160929]: Control Vault getting chip type
Aug 01 07:49:28 nixos fprintd[160929]: Citadel A0 CID7 Chip Found....
Aug 01 07:49:28 nixos fprintd[160929]: Can not find SBI file (bcmsbiCitadelA0_7.otp)
Aug 01 07:49:28 nixos fprintd[160929]: Missing files necessary for complete firmware update
Aug 01 07:49:28 nixos fprintd[160929]:                 FwUpgradeError. Check Firmware Files or CID used or Hardware etc. Error: 0x1c
Aug 01 07:49:28 nixos fprintd[160929]: Ignoring device due to initialization error: An unspecified error occurred!
Aug 01 07:49:28 nixos systemd[1]: Started Fingerprint Authentication Daemon.
Aug 01 07:50:15 nixos systemd[1]: fprintd.service: Deactivated successfully.
```
When the package is built, the firmware files are copied to the correct location, but it seems like fprintd cannot find them. Any help would be greatly appreciated!

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246503
base-commit: 7a031b95ea18a60c903fbee0897743a0e3297a89
