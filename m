From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.riscv*.buildPackages.clang_10+ will fail to build due to passing a Clang-specific option to gcc
Date: Wed, 25 Aug 2021 05:00:45 +0000
Message-ID: <135628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135628
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting up a cross compilation environment using recent versions of Clang, the compilation of `compiler-rt` will fail due to passing a Clang-specific flag `-fforce-enable-int128`.

### Steps To Reproduce
```
nix-shell -I nixpkgs=channel:nixpkgs-unstable -p pkgsCross.riscv32-embedded.buildPackages.clang_10
nix-shell -I nixpkgs=channel:nixpkgs-unstable -p pkgsCross.riscv32-embedded.buildPackages.clang_11 # Fixed pending patch.
nix-shell -I nixpkgs=channel:nixpkgs-unstable -p pkgsCross.riscv32-embedded.buildPackages.clang_12
```
### Expected behavior
A successful build of `compiler-rt` and eventually `clang`.

### Additional context
A workaround could be to use `clangNoCompilerRt` to bootstrap the `compiler-rt` as part of the derivation for RISC-V platforms. I am also not 100% sure that this is the behavior that the upstream LLVM contributors intended [(relevant LLVM change set)](https://reviews.llvm.org/D43105). The Clang runtimes for more established architectures (e.g., [32-bit Arm](https://llvm.org/docs/HowToCrossCompileBuiltinsOnArm.html)) can be built with the equivalent GCC cross compiler and avoid Clang-specific flags.

### Notify maintainers

CC: @lovek323 @7c6f434c @dtzWill @primeos

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"                                     
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.11, NixOS, 21.05.2549.a1007637cea (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2693.d5aadbefd65, unstable-21.11pre310725.870959c7fb3"`
 - channels(trepetti): `"rust-overlay, unstable-21.11pre310725.870959c7fb3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [clang_10, clang_11, clang_12]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135628
