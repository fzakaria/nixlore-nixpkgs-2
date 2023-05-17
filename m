From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buck2: init at unstable-2023-05-17
Date: Wed, 17 May 2023 17:53:34 +0000
Message-ID: <232471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232471
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds [buck2](https://github.com/facebook/buck2) with the ability to auto update. A big thanks to @thoughtpolice for the [inspiration on where to start](https://github.com/thoughtpolice/buck2-nix) as well as from the folks at @DeterminateSystems on advice on how to handle the difficult bits here.

> "A large-scale build tool. The successor to Buck."
> -- [https://buck2.build](https://buck2.build/)

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Additional checks

- [x] Ran `nix-build -A buck2` to produce the artifacts tested
- [x] Ran `pkgs/development/tools/build-managers/buck2/update.sh` manually with varying changes to `default.nix` upon each run to simulate update scenarios

###### Additional notes

- Fixes #226677
- Related Issue mozilla/nixpkgs-mozilla#304
- Related PR mozilla/nixpkgs-mozilla#309

###### Potential Issues

- ~~Needed to pass `--allow ifd` for `nixpkgs-review pr` to be successful~~ (EDIT: fixed)
- Did not add anything to the release notes as `buck2` is not a service

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232471
base-commit: 2515b0e0dc65496ac52a6a15c6de58008f16a439
