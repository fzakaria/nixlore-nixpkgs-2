From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/11]_rocm:_5.1.0_=E2=86=92_5.2.1?=
Date: Tue, 16 Aug 2022 17:32:49 +0000
Message-ID: <187005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187005
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Update rocm packages to 5.2.1 (or 5.2.0 where that is the latest version).

There’s a major change here, which is the way that the rocm llvm fork is built. Previously it was a mixture between the “normal” nix llvm build with some unnecessary stuff stripped out and custom changes for rocm.
This caused a lot of pain and time when updating rocm (similar to how llvm is updated in nix).

For running hip and rocm, all the llvm components are needed anyway, so now llvm is built as a single derivation, which is the form llvm gets tested for rocm. This simplifies the build system a *lot* (look at all the lines and patches we don’t need anymore!).

Another important change is the `dontLink` detection in the clang/clang++
wrapper script: When compiling with `--cuda-device-only`,
the linker must not be set, otherwise e.g. the blender kernels fail to
compile.

I finally managed to get blender rendering on the gpu with hip :tada: (currently on my [blender](https://github.com/Flakebi/nixpkgs/tree/blender) branch, I’ll put up the PR when this one is merged)

I tested some hip and OpenCL examples.

Builds are on the flakebi cachix, so you can use
```
cachix use flakebi
nix-build -A hip
nix-build -A blender-hip
nix-build -A rocm-opencl-icd
```
###### Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @InternetUnexplorer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187005
base-commit: d2ce318bd4676a45acb9c0cb3836c0d230648ef3
