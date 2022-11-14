From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/stdenv: normalize attributes where setup.sh makes no distinction
Date: Mon, 14 Nov 2022 05:36:47 +0000
Message-ID: <201131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201131
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This should wait until after `staging` for 22.11 has branched-off.**

###### Description of changes

This PR normalizes the final attrset immediately before it is passed to `builtins.derivation`, deleting attributes whose value is `[]`,    `""`, or `false` if `setup.sh` treats that particular value for that    particular attribute indentically to the attribute being absent.

As a result of this PR, it is possible to add, to an existing derivation, an attribute with the form:
```
  hardeningFlags = lib.optionals stdenv.hostPlatform.isFrobnicator [
    ...
```
without triggering an unnecessary mass-rebuild unless Frobnicator is one of the Hydra `supportedPlatforms`.  Previously it was necessary to either use the non-idiomatic:
```
  if !stdenv.hostPlatform.isFrobnicator then null else [
```
or to trigger a mass-rebuild and suffer OfBorg's "red ovals of doom" on the PR.  The latter case tends to lead to stale and forgotten PRs.

Recent example: https://github.com/NixOS/nixpkgs/pull/199978#discussion_r1021076072

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux (in progress)
  - [ ] powerpc64le-linux (in progress)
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201131
base-commit: 03b7e9d16216663d1829e39003d4cebf9a0e22e9
