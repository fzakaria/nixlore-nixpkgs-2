From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: use the same clang/libclang as rustc
Date: Mon, 06 Feb 2023 01:32:24 +0000
Message-ID: <207352.c1418363441@nixpkgs.nixlore.dev>
In-Reply-To: <207352@nixpkgs.nixlore.dev>
References: <207352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207352#issuecomment-1418363441
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke [nix-du](https://hydra.nixos.org/build/204554312) and [Attic](https://github.com/zhaofengli/attic) on Darwin because it introduces mismatched libcxx versions, though the blame lies elsewhere in the chain.

With the PR, here is the generated `bindgenHook` on `aarch64-darwin`:
```bash
populateBindgenEnv () {
    export LIBCLANG_PATH=/nix/store/g3gmlnvvmrqiir447i5qjpvcdx5gqy5z-clang-14.0.6-lib/lib
    BINDGEN_EXTRA_CLANG_ARGS="$(< /nix/store/3gqvvrx5plnb3cd9wf587s2za85yggv1-clang-wrapper-14.0.6/nix-support/cc-cflags) $(< /nix/store/3gqvvrx5plnb3cd9wf587s2za85yggv1-clang-wrapper-14.0.6/nix-support/libc-cflags) $(< /nix/store/3gqvvrx5plnb3cd9wf587s2za85yggv1-clang-wrapper-14.0.6/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE"
    export BINDGEN_EXTRA_CLANG_ARGS
}
```
Let's take a look at `libcxx-cxxflags` first:
```
-isystem /nix/store/5qwz665n6dgr0id7lgrmyqmqkkm6yg1l-libcxx-14.0.6-dev/include/c++/v1
```
Nothing out of the ordinary here, with `libcxx-14.0.6` selected as intended.

However, overriding `libcxx` isn't that easy. Using the default `stdenv` with Clang 11, `-isystem /nix/store/5sby1xhsk6dzi83lsfrxp3w2hz32r3j7-libcxx-11.1.0-dev/include/c++/v1` is forcibly injected in `cc-wrapper`. Other `-isystem` flags against `libcxx-11.1.0` are added straight into `NIX_CFLAGS_COMPILE` [here](https://github.com/NixOS/nixpkgs/blob/d3794666319080b160c3909892774423316ea98c/pkgs/build-support/cc-wrapper/setup-hook.sh#L63-L78) in the setup hook :cursing_face:

As you would expect, things won't work that well when the headers are mixed. Even for a trivial program, everything breaks apart:
```cpp
# sadness.cpp
#include <cstdlib>
int main() {}
```
```console
[nix-shell:~/Git/attic]$ which clang++
/nix/store/bwscr98440mhhlg556fqhp5ll2fxnfic-clang-wrapper-11.1.0/bin/clang++

[nix-shell:~/Git/attic]$ clang++ --version
clang version 11.1.0
Target: aarch64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/ssfpjhrysqf6ywz5sqi8gpz28zc23kiy-clang-11.1.0/bin

[nix-shell:~/Git/attic]$ clang++ $BINDGEN_EXTRA_CLANG_ARGS sadness.cpp 
In file included from sadness.cpp:2:
In file included from /nix/store/5qwz665n6dgr0id7lgrmyqmqkkm6yg1l-libcxx-14.0.6-dev/include/c++/v1/cstdlib:85:
/nix/store/5qwz665n6dgr0id7lgrmyqmqkkm6yg1l-libcxx-14.0.6-dev/include/c++/v1/stdlib.h:148:34: error: unknown type name 'ldiv_t'
inline _LIBCPP_INLINE_VISIBILITY ldiv_t div(long __x, long __y) _NOEXCEPT {
                                 ^
/nix/store/5qwz665n6dgr0id7lgrmyqmqkkm6yg1l-libcxx-14.0.6-dev/include/c++/v1/stdlib.h:149:12: error: no member named 'ldiv' in the global namespace
  return ::ldiv(__x, __y);
         ~~^
/nix/store/5qwz665n6dgr0id7lgrmyqmqkkm6yg1l-libcxx-14.0.6-dev/include/c++/v1/stdlib.h:152:34: error: unknown type name 'lldiv_t'
inline _LIBCPP_INLINE_VISIBILITY lldiv_t div(long long __x,
                                 ^
/nix/store/5qwz665n6dgr0id7lgrmyqmqkkm6yg1l-libcxx-14.0.6-dev/include/c++/v1/stdlib.h:154:12: error: no member named 'lldiv' in the global namespace
  return ::lldiv(__x, __y);
         ~~^
[snip]
```
I'm not sure how to best address this, and the whole thing looks like a house of cards. We _could_ make `rustPlatform.buildRustPackage` use the rustc stdenv by default, but still dev shells on the default stdenv remain broken without manual overrides. From a practical standpoint, I think we should revert this PR while we look for a better approach.
