From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python310Packages.tables: Fix build (probably, hopefully)
Date: Wed, 08 Mar 2023 02:23:46 +0000
Message-ID: <220086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220086
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages ndindex as a dependency for blosc2.
Packages blosc2 as a dependency for tables.

Adds missing dependency to tables and update the check phase.

Tests take a while, not going to wait for them to finish. :zzz:
```
tables> running install tests
tables> -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
tables> PyTables version:    3.8.0
tables> HDF5 version:        1.14.0
tables> NumPy version:       1.24.2
tables> Numexpr version:     2.8.4 (not using Intel's VML/MKL)
tables> Zlib version:        1.2.13 (in Python interpreter)
tables> LZO version:         2.10 (Mar 01 2017)
tables> BZIP2 version:       1.0.8 (13-Jul-2019)
tables> Blosc version:       1.21.1 (2021-10-06)
tables> Blosc compressors:   blosclz (2.5.1), lz4 (1.9.3), lz4hc (1.9.3), zlib (1.2.11), zstd (1.5.0)
tables> Blosc filters:       shuffle, bitshuffle
tables> Blosc2 version:      2.7.1 (2023-02-22)
tables> Blosc2 compressors:  blosclz (2.5.1), lz4 (1.9.4), lz4hc (1.9.4), zlib (1.2.11.zlib-ng), zstd (1.5.4)
tables> Blosc2 filters:      shuffle, bitshuffle
tables> Cython version:      0.29.33
tables> Python version:      3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0]
tables> Platform:            Linux-6.1.15-x86_64-with-glibc2.35
tables> Byte-ordering:       little
tables> Detected cores:      64
tables> Default encoding:    utf-8
tables> Default FS encoding: utf-8
tables> Default locale:      (en_US, UTF-8)
tables> -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
tables> Performing only a light (yet comprehensive) subset of the test suite.
tables> If you want a more complete test, try passing the --heavy flag to this script
tables> (or set the 'heavy' parameter in case you are using tables.test() call).
tables> The whole suite will take more than 4 hours to complete on a relatively
tables> modern CPU and around 512 MB of main memory.
tables> -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
```
15 minutes in...

#219444

###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220086
base-commit: 0f5b82ce72acb2c35300bb55b68c5adf388755b7
