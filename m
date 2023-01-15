From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] autoPatchelfHook: fix symlink handling
Date: Sun, 15 Jan 2023 12:56:21 +0000
Message-ID: <210908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210908
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The [new](https://github.com/NixOS/nixpkgs/pull/149731) `autoPatchelfHook` builds a list of library files/paths to speed up library discovery when patching elf files.  However, under certain circumstances, this list gets faulty entries, leading to broken RPATHs.

In https://github.com/NixOS/nixpkgs/pull/172372 a workaround for `tsm-client` was implemented as its build process triggered the bug.  In https://github.com/NixOS/nixpkgs/pull/172372#issuecomment-1194687183 `autoPatchelfHook` author @layus uncovered and analysed the underlying bug, and drafted a patch to fix `auto-patchelf`.  Please see there or in the commit message for more details on the bug and the fix.

The pull-request at hand implements that patch, and removes the workaround from `tsm-client`.

`autoPatchelfHook` does not have a maintainer. Notifying its author and CODEOWNER:

Dear @layus , I took the liberty to wrap your patch in the pull request at hand.  Please have a look to verify if this is according to your intentions and could be merged.


###### Things done

I tested the fixed `autoPatchelfHook` with `tsm-client` and `zoom-us`:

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210908
base-commit: 9fa8315130cbf04771756ecd186c73f386e1f1d7
