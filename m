From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] CrystFEL: support aarch64-linux and HDF5 on Darwin
Date: Wed, 01 Mar 2023 10:07:54 +0000
Message-ID: <218968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218968
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The CrystFEL software used to not run on aarch64. This is due to:

1. An old version of the dependent library libccp4, which couldn't find the `gfortran` dependency. There is a newer version, 8.0.0 of this software, but this didn't work out of the box either (the CMake build process assumes certain unnecessary libraries to be installed), so the author of CrystFEL recommended to me to use a patch that adds the meson build systems instead. This is also used by the official package, see [here](https://gitlab.desy.de/thomas.white/crystfel/-/blob/doc-test/subprojects/libccp4c.wrap) (in nixpkgs, I avoided the wrap functionality and packaged the dependencies using Nix instead). It does not depend on gfortran anymore, it only builds the C version (for CrystFEL, only that is important).
2. On `aarch64-darwin`, the function `fmemopen` doesn't exist (used to map a region of memory to a `FILE*` pointer). The corresponding code I patched and sent the patch upstream (see [here](https://gitlab.desy.de/thomas.white/crystfel/-/merge_requests/10)). On `aarch64-linux`, we have the `memorymappingHook` which (still) works.

Also, the HDF5-External-Filter-Plugin didn't work on Darwin because of a linker issue. This has been fixed by an external contributor.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218968
base-commit: ba18b89aa32d72db372efbd2459b63c27cacacb0
