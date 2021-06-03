From: "peterhil" <peterhil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_12.compiler-rt fails to build on MacOS Mojave
Date: Thu, 03 Jun 2021 02:25:34 +0000
Message-ID: <125449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125449
X-GitHub-Login: peterhil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building `clang_12` or `llvmPackage_12.compiler-rt` fails with:
```
[ 67%] Built target clang_rt.builtins_x86_64_osx
[ 67%] Built target RTfuzzer.osx
make: *** [Makefile:149: all] Error 2
builder for '/nix/store/lllxgbd4k1jr0msbjmi22vl3j15lwj22-compiler-rt-12.0.0.drv' failed with exit code 2
cannot build derivation '/nix/store/g5y336if01gag8vi1mdlsq3l95hsz956-clang-wrapper-12.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g5y336if01gag8vi1mdlsq3l95hsz956-clang-wrapper-12.0.0.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.clang_12`
2. wait until approximately 70% (sometimes a few percent earlier)

**Additional context**
Compilation log for `nix-shell --pure` with only `clang_12`:
[clang_12.txt](https://github.com/NixOS/nixpkgs/files/6588426/clang_12.txt)

Compilation log for `nix-shell --pure` with only `llvmPackages_12.compiler-rt`:
[rt-compiler.txt](https://github.com/NixOS/nixpkgs/files/6588427/rt-compiler.txt)

I had this problem with Sierra with XCode 9.2 also.
I just upgraded to Mojave 10.14.6 and XCode 11.13.1.

**Notify maintainers**

@lovek323 @dtzWill @primeos @matthewbauer

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.11`
 - channels(peterhil): `"darwin"`
 - channels(root): `"nixpkgs-21.05pre290801.7013a0f2791"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: llvmPackages_12.compiler-rt
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125449
