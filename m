From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Sat, 29 Jan 2022 00:29:31 +0000
Message-ID: <157213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Some overdue maintenance tasks and some features all users have been waiting for. 🏡

- [x] Create a home-automation module category and move home-assistant into it
- [x] Update default package example with something reasonable that makes onboarding work
- [x]  Clean up old patches
- [x] Wait for `network-online.target`
  - I've seen multiple components fail when the network isn't ready yet :(
- [x] Update module interface
  - [x] rfc42 style configuration
    - [x] use `pkgs.formats`
  - [x] allow configuring `extraComponents` and `extraPackages` from the module
    - This is so we don't require people to overwrite the package themselves, which has a bad discoverability
  - [x] Apply `autoExtraComponents` unconditionally and remove the option
  - [x] Migrate default configuration (timezone, port, lovelace mode) and remove `applyDefaultConfig` option

Postponed
- [ ] Allow use of the static files functionality by following symlinks in `/var/lib/hass/www` (served as `/local`)
- [ ] Custom lovelace modules
- [ ] Custom components
  - [ ] Propagating python dependencies

Open questions:

- ~~Rename `config` to `settings`? And `lovelaceConfig` to `lovelaceSettings`?~~
- ~~How to create optional `mkOption` fields? Not well supported, have to all `null` values and filter them out recursively.~~

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157213
base-commit: ed9c8d388e818858102b8956ee140a4cc18bb3b3
