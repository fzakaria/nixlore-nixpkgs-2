From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Thu, 29 Jun 2023 08:26:39 +0000
Message-ID: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This change which involves creating multiple outputs for CUDA redistributable packages.

We use a script to find out, ahead of time, the outputs each redist package provides. From that, we are able to create multiple outputs for supported redist packages, allowing users to specify exactly which components they require.

Beyond the script which finds outputs ahead of time, there is some custom code involved in making this happen. For example, the way Nixpkgs typically handles multiple outputs involves making `dev` the default output when available, and adding `out` to `dev`'s `propagatedBuildInputs`.

Instead, we make each output independent of the others. If a user wants only to include the headers found in a redist package, they can do so by choosing the `dev` output. If they want to include dynamic libraries, they can do so by specifying the `lib` output, or `static` for static libraries.

To avoid breakages, we continue to provide the `out` output, which becomes the union of all other outputs, effectively making the split outputs opt-in.

Additional changes:

- Overrides for CUDA 12.x packages to ensure `patchelf` succeeds.
- Refactored overrides for CUDA 12.x packages to use only the outputs they require from other CUDA packages.
- `autoPatchelfIgnoreMissingDeps` set to ignore `libcuda.so.1` specifically instead of all libs, removing the possibility of breakages by accidentally ignoring libraries we should be linking.

###### Show us the numbers!

All found by building against `master` and this branch, with `--impure` and a local Nixpkgs configuration of
```nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
  cudaForwardCompat = false;
}
```
- cuDNN closure/NAR size went from 2.4G to 1.1G.
  - Comparing `master`'s `cudnn` to this branch's `cudnn.lib`.
- Magma closure size went from 2.9G to 1.6G.
  - Comparing `master` with this branch (same attribute name).
  - Build targeted capability 8.9 (Ada Lovelace) with CUDA 11.8.
  - Mostly as a result of dropping dependencies on static cuBLAS and cuSPARSE.
- PyTorch closure size went from 9.7G to 8.4G.
  - Comparing `master` with this branch (same attribute name).
  - Build targeted capability 8.9 (Ada Lovelace) with CUDA 11.8.
  - Much greater gains to be had in migrating away from CUDA Toolkit.
    - Decrease comes entirely from switch to `cudnn.lib` instead of `cudnn`.
    - Magma does not contribute to the closure size, because we link against it statically.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/240498
base-commit: ad1abff502281b7fea02f62276c7af2cb760c23d
