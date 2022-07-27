From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 27 Jul 2022 13:12:45 +0000
Message-ID: <183099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This updates pynitrokey as part of the [Summer of Nix](https://summer.nixos.org/).
It introduces a few new packages that are new dependencies of pynitrokey.

A few notes on how this is packaged:

 * It depends on https://github.com/NixOS/nixpkgs/pull/180075, which fixes the nrfutil package, a new dependency of pynitrokey. This PR’s branch includes the commits from that PR to make it build self-contained, but it should not be merged before the other PR is merged.
 * It does not fully use pypemicro, which is an optional dependency of some projects. Where it is a hard dependency, it is patched out. The reason is that it packages prebuilt shared libraries for which no source code is available: https://github.com/NXPmicro/pypemicro/issues/10
 * Since I can’t guarantee that I will be able to maintain this after Summer of Nix, I also added @frogamic as a maintainer to each package, I hope this is okay for you.
 * I don’t own a Nitrokey device and couldn’t test this with real hardware. All (well, most, cf. spsdk) tests for the dependencies pass and the CLI looks functional, so I think it should work. @devhell @frogamic, you were involved in initially adding the package, could you please test if this works with a Nitrokey?
 * I also ran into https://github.com/NixOS/nixpkgs/issues/176917, which I addressed by adding `binutils.bintools` to the downstream packages and wrapping the binaries with a `LD_LIBRARY_PATH` including OpenSSL. I don’t know if this is the preferred way to do this.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/183099
base-commit: a1bc7b4dbe4f0f979d810e71b40e1ab6c1768d33
