From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmm: build fails with `enableCuda = true`
Date: Fri, 16 Dec 2022 10:22:44 +0000
Message-ID: <206377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206377
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails in the test phase when CUDA is enabled with errors like this:
```
/build/source/build/TestCudaCompiler: error while loading shared libraries: libcuda.so.1: cannot open shared object file: No such file or directory
```

Note that the [NixOS-QChem version](https://github.com/markuskowa/NixOS-QChem/blob/378628cee1405788bb54dafa83c412b43b8bf97c/pkgs/apps/openmm/default.nix) did not have this problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A openmm --arg overlays '[(self: super: {openmm=super.openmm.override { enableCuda = true; };})]' `

### Build log
https://gist.github.com/markuskowa/e2c6a106f1022516fc047928ce89eccc

### Notify maintainers
@sheepforce

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206377
