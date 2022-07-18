From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] hopper: update to 5.7.0, add darwin support
Date: Mon, 18 Jul 2022 11:38:13 +0000
Message-ID: <181941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181941
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updates hopper to v5.7.0, adds support for macOS, and marks hopper as unsupported on aarch64-linux (only x86_64 binary releases are [provided](https://www.hopperapp.com/download.html) for Linux).

From the hopper [changelog](https://www.hopperapp.com/rss/html_changelog.php), for 5.5.3 to 5.7.0:
```
Version 5.7.0 (2022-07-08 16:54:15)

    Improves the decompilation of Objective-C programs extracted from the DYLD cache,
    Fixes the display of 32-bit operands formatted as a float. 

Version 5.6.1 (2022-06-29 17:46:54)

    Improves DYLD cache path discovery on macOS Ventura,
    Slightly improves the decompiler output,
    Fixes a crash on multi-display systems when the computer was awakened,
    Fixes conditional jump instructions on the PowerPC plugin. 

Version 5.6.0 (2022-05-31 12:51:35)

    Adds a decompiler's option which removes (almost) all GOTO statements. This is still considered as beta as it introduces a lot of temporary variables.
    Adds a way to change the fields order of a structure, a union or an enum.
    Adds a way to change the arguments order of a method signature.
    Fixes an issue with the disassembly of the CCMP instruction (AArch64). 
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181941
base-commit: dcb0d8e968aa51643b3107d7f7bc0293a42df4bb
