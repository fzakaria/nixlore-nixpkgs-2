From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.torch: drop submodules in favor of Nixpkgs
Date: Fri, 23 Jun 2023 05:09:00 +0000
Message-ID: <239291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

> **WARNING**
>
> This PR is stacked on https://github.com/NixOS/nixpkgs/pull/240498 and cannot be merged before it.

Closes https://github.com/NixOS/nixpkgs/issues/239211.

> **Warning**
> This is a draft in the "it doesn't work right yet" sense.

Todo:

- [x] cpuinfo
  - [x] https://github.com/pytorch/cpuinfo/pull/153
- [ ] FXdiv
  - [ ] https://github.com/Maratyszcza/FXdiv/pull/5
- [ ] FP16
  - [ ] https://github.com/Maratyszcza/FP16/pull/23
- [ ] pthreadpool
  - [ ] https://github.com/Maratyszcza/pthreadpool/pull/27
- [ ] psimd
  - [ ] https://github.com/Maratyszcza/psimd/pull/5
- [ ] XNNPACK
  - [ ] https://github.com/google/XNNPACK/pull/5031
- [ ] pytorch
  - [x] https://github.com/pytorch/pytorch/pull/104511
  - [x] https://github.com/pytorch/pytorch/pull/104611
  - [ ] https://github.com/pytorch/pytorch/pull/104615
  - [ ] https://github.com/pytorch/pytorch/pull/104576
- [ ] FBGEMM
  - [ ] https://github.com/pytorch/FBGEMM/pull/1859
  - [ ] GPU support
- [ ] cudnn-frontend
- [ ] cutlass
- [ ] foxi (used by caffe2's ONNX: https://github.com/houseroad/foxi)
- [ ] ideep (header-only, must use the same version PyTorch pins)
- [ ] ittapi (x86 only, defaults on, `USE_ITT` flag Intel profiling: https://github.com/intel/ittapi)
- [ ] kineto (would be nice to package, but depends on dynolog, which is a mix-language package involving Rust and seems like a pain to package)
- [ ] nlohmann (only used by iOS/CoreML: https://github.com/pytorch/pytorch/pull/80322)
- [ ] onnx (already present in Nixpkgs but not picked up by CMake -- is this due to it being built by Python?)
- [ ] onnx-tensort
- [ ] pocketfft (used only when MKL is not available: https://github.com/pytorch/pytorch/blob/54f33265dba0d0782febe8bf8029efb2d0b29ac1/cmake/Dependencies.cmake#L285)

PyTorch efforts regarding upstream CMake:

- https://github.com/pytorch/pytorch/pull/82695
- https://github.com/pytorch/pytorch/issues/76082
- https://github.com/pytorch/pytorch/pull/95153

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/239291
base-commit: 85e26164bd8309d097fba1508445ade0420e361e
