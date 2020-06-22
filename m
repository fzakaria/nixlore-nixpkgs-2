From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang fails to build a shared library with atomics on linux
Date: Mon, 22 Jun 2020 13:36:22 +0000
Message-ID: <91285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91285
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Clang or `cc-wrapper` adds a directory with static (non-relocatable) gcc libs to the linker path (`${gcc-unwrapped}/lib64`). When trying to build a shared object, the linker errors with:
```
/nix/store/ivmds12g88jbjf8famgwkj36a4rrfcy6-binutils-2.31.1/bin/ld: /nix/store/7rnys4pl8v7sb72ljbhzr3wjfly339rg-gcc-9.3.0/lib64/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../lib64/libatomic.a(glfree.o): relocation R_X86_64_32S against `.rodata' can not be used when making a shared object; recompile with -fPIC
```
The same code builds correctly if the linker is called though gcc, because that uses the `lib` output of `gcc-unwrapped`. Looking at the `cc-ldflags` file of the wrapped, it adds `${gcc-unwrapped.lib}/x86_64-unknown-linux-gnu/lib`, which does not exist on my system. Maybe it should for consistency with cross-compiling toolchains?

I actually expected clang to link to `compiler-rt` for atomic support, but I discovered that these functions are disabled by default in LLVM's CMake scaffold.

**To Reproduce**
Steps to reproduce the behavior:
1. `shell.nix`:
``` nix
{ pkgs ? import <nixpkgs> { }, useClang ? false }:
let
  inherit (pkgs) lib;
  llvmPkgs = pkgs.llvmPackages_10;
  stdenv = if useClang then llvmPkgs.stdenv else pkgs.stdenv;
  mkShell = pkgs.mkShell.override { inherit stdenv; };
in
mkShell {
  name = "stdenv-" + (if useClang then "clang" else "gcc");
  hardeningDisable = [ "fortify" ];
}
```
`src.cxx`:
``` cpp
#include <atomic>
#include <cstdint>

int main()
{
  auto x = std::atomic<int>{};
  return !std::atomic_is_lock_free(&x);
}
```
2.  Build it with gcc:
```
nix-shell --arg useClang false --run "c++ -std=c++17 -shared -o lib.so src.cxx -fpic -latomic -v"
```
3. Build it with clang:
```
nix-shell --arg useClang true --run "c++ -std=c++17 -shared -o lib.so src.cxx -fpic -latomic -v"
```
**Expected behavior**
It links to `libatomic.so` like gcc does.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.46, NixOS, 20.09.git.9c77f653c45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre229574.0a146054bdf"`
 - channels(tobim): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91285
