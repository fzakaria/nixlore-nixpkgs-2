From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Foundationdb: package 7.1.26
Date: Wed, 08 Feb 2023 16:31:50 +0000
Message-ID: <215336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds [foundationdb 7.1.26](https://github.com/apple/foundationdb/releases/tag/7.1.26) ([release notes](https://github.com/apple/foundationdb/blob/19f027d7c37dbf6521ef4c04fcde0e60ef2bf37c/documentation/sphinx/source/release-notes/release-notes-710.rst#7126)).

My machine gets about halfway through compilation before giving up (~600/1200 compilation units); I suspect it's simply not powerful enough (even with a swapfile and compiling from TTY without Wayland running). ~~My aim with this PR is that either CI will pull through (though I doubt every branch build builds new packages) or that someone with a more powerful machine will come along to test.~~ See below; someone confirmed this is building.

Let me know if I need to change some commit messages. ~~The last one is marked WIP as I haven't been able to fully test it yet due to the above compilation issues.~~

Closes #97683.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - ~~[ ] x86_64-darwin~~ N/A
  - ~~[ ] aarch64-darwin~~ N/A
- ~~[x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))~~ N/A
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215336
base-commit: 3947e917cff9fae375de969bd31d12e4be7ca44b
