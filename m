From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Mon, 20 Feb 2023 21:35:22 +0000
Message-ID: <217367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- `cudaFlags` is rewritten to capture all of NVIDIA's supported architectures.
  - A new `gpus.json` is added containing support GPUs, their architecture name, and their compute capability (as well as the range of CUDA versions which support them).
  - Packages dependent on `cudaFlags` have been updated to match.
- Fixes #215436.
- `torch` exposes (via `passthru`) `gpuTargetString` and `cudaCapabilities` for `torchvision` and other consumers so they can avoid re-creating it.
  - Re-using the string/filtered compute capabilities has the added benefit of `torchvision` being built with support for only the GPUs defined in `torch`'s `cpp_extension.py`: https://github.com/pytorch/pytorch/blob/49444c3e546bf240bed24a101e747422d1f8a0ee/torch/utils/cpp_extension.py#L1751.
- `torchvision` re-uses the `gpuTargetString` computed by `torch`

On changing `torch` and `torchvision`:

- Some packages hard-code supported architectures -- `torch` and `torchvision` are two such packages.
  - `torch`'s list can be found here: https://github.com/pytorch/pytorch/blob/49444c3e546bf240bed24a101e747422d1f8a0ee/torch/utils/cpp_extension.py#L1751.
- I think packages which can be built with CUDA or ROCm support but only support certain architectures *should* include some way to ensure the flags provided to the package won't cause a build error.
- This way, the CUDA portion of Nixpkgs can add new architectures without causing breakages in packages like `torch`, which are aware of the architectures they support.
- Another package with hard-coded support is `magma`. I have a PR open which implements this design here: https://github.com/NixOS/nixpkgs/pull/217410.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Failures

- [x] python310Packages.persim
  - Unrelated. https://gist.github.com/ConnorBaker/4ff64c7f955d240f448c81ca6965006b.
- [x] python310Packages.kmapper
  - Unrelated. https://gist.github.com/ConnorBaker/81108ee28d2e59c160525e9783bf0486.
- [x] python310Packages.apache-beam
  - Unrelated. https://gist.github.com/ConnorBaker/08c8963e5da8263f3278f9a9638411ca.
  - Seems other python packages have also encountered this failure: https://github.com/NixOS/nixpkgs/pull/216494.
- [x] python310Packages.dalle-mini
  - Unrelated. https://gist.github.com/ConnorBaker/07157847a38ce26e51fc58370f84d1e1.
- [x] python310Packages.treex
  - Unrelated. https://gist.github.com/ConnorBaker/46a4486c4b781789d0a2276b07b0a92a.
- [x] python310Packages.tensorflowWithCuda
  - Unrelated. https://gist.github.com/ConnorBaker/79160741b25a51f46b36d12166c4df0d.
- [x] python310Packages.tensorflow-datasets
  - Due to python310Packages.tensorflowWithCuda failure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217367
base-commit: ebf07690d78f8b19a70d283cd5e5eb57f48dfe99
