From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] blas/lapack: increase flexibility of wrappers
Date: Mon, 07 Feb 2022 15:58:31 +0000
Message-ID: <158484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158484
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/NixOS/nixpkgs/pull/83888 was a big step forward to provide a simple interface for switching BLAS/LAPACK implementations. This PR fine-tunes the wrapper to extend the number of implementations that can be used by the wrapper. So far, only OpenBLAS and MKL were valid. After cleaning up `amd-blis`, `amd-libflame`,  `blas-reference`, and `lapack-reference`  these implementations can now also be exposed through the wrapper. While it may not seem necessary for `blas-reference`, `lapack-reference` it allows for a clean interface, where now all implementations can be swapped in exactly the same way.

This PR is also one step in cleaning up the handling of the ILP64/LP64 interfaces that these libraries support. All packages that provide blas/lapack implementations (except  MKL), now support the `blas64` boolean input parameter, which switches the interface at build time. Overrides now work for all above-mentioned implementations according to the following scheme:
```
 myblas = self.blas.override { isILP64=true; blasProvider = self.amd-blis; };
 mylapack = self.lapack.override { isILP64=true; lapackProvider = self.mkl; };
```
We now also build the attributes `blas-ilp64` and `lapack-ilp64` to have these 64 bit interfaces available right away. This will make it easier to build scientific applications that rely on it. Note, that while some applications decide at build time which interface to use, others only support either one and can not switch.

###### Things done
* Added `blas-ilp64` and `lapack-ilp64` to provide the 64 bit interfaces separately.
* Added the `blas64` flag to `amd-blis`, `amd-libflame`,  `blas-reference`, and `lapack-reference` and adapted the nix expressions to honor this flag. Note, that `amd-libflame` accepts only  `blas64 = false` at the moment.
* Fixed the BLAS/LAPACK wrappers to hand down the `isILP64` flag to the underlying implementation via `blas64`.
* Use `cmake` to build  `blas-reference`.
* Adopt blas/lapack-reference and amd-blis as a maintainer.
* Added a sentence to the manual mentioning the `blas/lapack-ilp64` attributes.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158484
base-commit: 67f24b2e3a1e9eccbd037cb95a0a1a6d7e7a80e5
