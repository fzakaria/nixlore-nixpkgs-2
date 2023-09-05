From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Tue, 05 Sep 2023 13:28:40 +0000
Message-ID: <253428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This pull request reworks the `tsm-client` module to be compliant with [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) a.k.a. freeform settings.

`tsm-client` uses a global configuration file that must contain coordinates for each server that it is supposed to contact, similar to `Host` entries in `~/.ssh/config`.  Each server section contains several key-value pairs that can easily be represented by a freeform attribute set.  Details of the change are explained in the corresponding commit message.

Adding migration code for existing configurations is not easy, as the migration happens inside an `attrsOf submodule ...` where `mkRemovedOptionModule` and `mkRenamedOptionModule` don't work out of the box.  This pull request adds additional options inside the submodule that are required by the migration modules to work properly.  All this migration code is added in a separate commit so it can easily be reverted later when it is no longer deemed necessary.  Details on how the migration mechanism works are also explained in the commit message.

Besides, this pull request adds some assertions for more thorough checks on the validity of the server configuration settings and performs some minor cleanups.

As soon as this is merged, the `tsm-client` checkbox in https://github.com/NixOS/nixpkgs/issues/144575 can be checked.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253428
base-commit: f742f2795a2372b55cd2693803061109d2dc26b0
