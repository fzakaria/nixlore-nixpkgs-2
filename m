From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ravenna-alsa-lkm-bondagit: init at unstable-2023-07-16
Date: Sun, 30 Jul 2023 23:33:45 +0000
Message-ID: <246268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246268
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Init the (customized) Merging Technologies Ravenna ALSA kernel module from https://github.com/bondagit/ravenna-alsa-lkm/

This module provides AES67 capability, (alongside a user-space control process, such as the [aes67-daemon](https://github.com/bondagit/aes67-linux-daemon) project, for which a NixOS PR will follow).

I have this running on my x86-64 linux system, enabled via:
```nix
boot.extraModulePackages = [ config.boot.kernelPackages.ravenna-alsa-lkm-bondagit ];
```
and auto-loaded with:
```nix
boot.kernelModules = [ ... "MergingRavennaALSA" ];
```
One question I have is, the upstream documentation notes that this module requires a kernel with:
```
NETFILTER
HIGH_RES_TIMERS
NETLINK
```
options enabled, but I couldn't figure out a way to define such a requirement from inside the driver's module package. One thought is, this driver is only really going to be pulled in as a dependency of the aes67-daemon package, for which I have a NixOS module, and these requirements can be encoded there. Is this the standard approach?

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246268
base-commit: 65b8a0dc858470d35ce13aca52f2cd0775f814f0
