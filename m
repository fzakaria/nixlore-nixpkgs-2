From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] adguardhome: add source for armv6l and armv7l
Date: Fri, 10 Feb 2023 01:55:44 +0000
Message-ID: <215608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215608
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds support for armv6l-linux and armv7l-linux. These are officially supported by the AdGuard team (they provide binaries for these architectures -- see release assets [here](https://github.com/AdguardTeam/AdGuardHome/releases)).

I cross compiled these two binaries on an x86_64 host. I'll be honest though, I only tested the armv6l binary (armv7l should also work -- it's supported by the project maintainers).

This is my first PR to nixpkgs so I apologize in advance if I overlooked something.

###### Things done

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
- [] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
     *NOTE*: I tried running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD --system armv6l-linux"` and it failed (some issue evaluating `configureFlags` of the derivation `grub-2.06`), but the [nixpkgs-review](https://github.com/Mic92/nixpkgs-review#review-changes-for-other-operating-systemsarchitectures) docs do mention not all hooks may execute correctly so I think this failure is fine (not sure).
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
    *NOTE*: I've only actually tested the armv6l binary. armv7l is supported by the AdGuard team though (see release assets [here](https://github.com/AdguardTeam/AdGuardHome/releases))
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215608
base-commit: 51d7844b9d2723fbaca38af31e4914768a3c890f
