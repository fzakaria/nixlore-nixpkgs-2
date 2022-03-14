From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.jaxlib: cudatoolkit is necessary in propagatedBuildInputs when cudaSupport is enabled
Date: Mon, 14 Mar 2022 23:39:51 +0000
Message-ID: <164176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164176
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The following script fails prior to this PR:
```python
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p python3 python3Packages.jax python3Packages.jaxlibWithCuda

# See https://github.com/NixOS/nixpkgs/blob/462770166e93a78b1586e8cfe481425b9db91525/pkgs/development/python-modules/jaxlib/bin.nix#L5-L14.

from jax import random
from jax.lib import xla_bridge

# Check that jaxlib can find the GPU
assert xla_bridge.get_backend().platform == "gpu"

# Check that we can generate PRNGKey's. This has been broken before. TODO: source?
rng = random.PRNGKey(0)

# Check that we can multiply matrices via cuDNN.
x = random.normal(rng, (100, 100))
x @ x
```
(Assuming your checkout of nixpkgs is located at `/home/ubuntu/dev/nixpkgs`, you can run with `NIX_PATH=/home/ubuntu/dev nixGLNvidia-510.47.03 ./tests/jax.test.py` on non-NixOS systems or `NIX_PATH=/home/ubuntu/dev ./tests/jax.test.py` on NixOS.)

This is already resolved in jaxlib-bin:
https://github.com/NixOS/nixpkgs/blob/73ad5f9e147c0d2a2061f1d4bd91e05078dc0b58/pkgs/development/python-modules/jaxlib/bin.nix#L123-L125

I came across this bug while working to develop a suite of GPU/CUDA-enabled tests: https://github.com/samuela/cuda-nix-testsuite.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164176
base-commit: 9f60e300d363c73d148d50bd6191950697cff01c
