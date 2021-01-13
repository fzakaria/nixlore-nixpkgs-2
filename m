From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ethminer: CUDA code fails to build
Date: Wed, 13 Jan 2021 14:43:48 +0000
Message-ID: <109283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109283
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm not sure what's exactly going on here, but it looks like the build is attempting to use gcc10 includes from somewhere, while the default nvcc from cudatoolkit only supports gcc9 at best. Maybe someone better versed with how cmake works on NixOS could take a look?
```
...
[ 57%] Building NVCC (Device) object libethash-cuda/CMakeFiles/ethash-cuda.dir/ethash-cuda_generated_ethash_cuda_miner_kernel.cu.o
4 warnings generated.
/nix/store/5wfh94xwg2hd7n82j8klgn4nmf07is24-gcc-10.2.0/include/c++/10.2.0/type_traits(1396): error: type name is not allowed
...
```
**To Reproduce**
Steps to reproduce the behavior:
1. Try to build `pkgs.ethminer` from nixpkgs (213286bb181c9b6588bb5c4fa130301cefc90dd0).

**Expected behavior**
The package builds successfully with CUDA support.

**Additional context**
Persists after version bump

**Notify maintainers**

cc @nand0p @breakds

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.ethminer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109283
