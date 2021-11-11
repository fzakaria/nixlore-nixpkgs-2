From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] firefox fails to build (seemingly after rust-1.56 update)
Date: Thu, 11 Nov 2021 02:31:36 +0000
Message-ID: <144670.c965935482@nixpkgs.nixlore.dev>
In-Reply-To: <144670@nixpkgs.nixlore.dev>
References: <144670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144670#issuecomment-965935482
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a packaging issue of llvm13, not rust.

I extract the llvm13-stdenv from firefox, and it cannot compile a simple C++ program. Changing to `llvmPackages_13` to 12 works fine.
```nix
{ pkgs ? import ./. {} }:
with pkgs;
let
  # llvmPkgs = llvmPackages_13.override { bootBintoolsNoLibc = null; bootBintools = null; }; # firefox use this, but actually has no effect.
  llvmPkgs = llvmPackages_13;
  buildStdenv = overrideCC stdenv llvmPkgs.clangUseLLVM;
in buildStdenv.mkDerivation {
  name = "test";
  dontUnpack = true;
  buildPhase = ''
    echo $CXX
    echo '#include <cmath>' >test.cc
    mkdir $out
    $CXX -c test.cc -o $out/test.o
  '';
  dontInstall = true;
}
```
Build log (not exactly the same but similar)
```
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
clang++
In file included from test.cc:1:
In file included from /nix/store/l2kn6yyhxfz9rq8g0cl3za143wzr5s4k-libcxx-13.0.0-dev/include/c++/v1/cmath:308:
In file included from /nix/store/l2kn6yyhxfz9rq8g0cl3za143wzr5s4k-libcxx-13.0.0-dev/include/c++/v1/math.h:300:
[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:38:12: [0m[0;1;31merror: [0m[1mno member named 'abs' in namespace 'std'[0m
using std::abs;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:39:12: [0m[0;1;31merror: [0m[1mno member named 'acos' in namespace 'std'[0m
using std::acos;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:40:12: [0m[0;1;31merror: [0m[1mno member named 'asin' in namespace 'std'[0m
using std::asin;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:41:12: [0m[0;1;31merror: [0m[1mno member named 'atan' in namespace 'std'[0m
using std::atan;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:42:12: [0m[0;1;31merror: [0m[1mno member named 'atan2' in namespace 'std'[0m
using std::atan2;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:43:12: [0m[0;1;31merror: [0m[1mno member named 'cos' in namespace 'std'[0m
using std::cos;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:44:12: [0m[0;1;31merror: [0m[1mno member named 'sin' in namespace 'std'[0m
using std::sin;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:45:12: [0m[0;1;31merror: [0m[1mno member named 'tan' in namespace 'std'[0m
using std::tan;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:46:12: [0m[0;1;31merror: [0m[1mno member named 'cosh' in namespace 'std'[0m
using std::cosh;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:47:12: [0m[0;1;31merror: [0m[1mno member named 'sinh' in namespace 'std'[0m
using std::sinh;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:48:12: [0m[0;1;31merror: [0m[1mno member named 'tanh' in namespace 'std'[0m
using std::tanh;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:49:12: [0m[0;1;31merror: [0m[1mno member named 'exp' in namespace 'std'[0m
using std::exp;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:50:12: [0m[0;1;31merror: [0m[1mno member named 'frexp' in namespace 'std'[0m
using std::frexp;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:51:12: [0m[0;1;31merror: [0m[1mno member named 'ldexp' in namespace 'std'[0m
using std::ldexp;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:52:12: [0m[0;1;31merror: [0m[1mno member named 'log' in namespace 'std'[0m
using std::log;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:53:12: [0m[0;1;31merror: [0m[1mno member named 'log10' in namespace 'std'[0m
using std::log10;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:54:12: [0m[0;1;31merror: [0m[1mno member named 'modf' in namespace 'std'[0m
using std::modf;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:55:12: [0m[0;1;31merror: [0m[1mno member named 'pow' in namespace 'std'[0m
using std::pow;
[0;1;32m      ~~~~~^
[0m[1m/nix/store/a87yinndp3fgpxxfxb9fyr9aln5yzsr7-gcc-10.3.0/lib64/gcc/x86_64-unknown-linux-gnu/10.3.0/../../../../include/c++/10.3.0/math.h:56:12: [0m[0;1;31merror: [0m[1mno member named 'sqrt' in namespace 'std'[0m
using std::sqrt;
[0;1;32m      ~~~~~^
[0m[0;1;31mfatal error: [0m[1mtoo many errors emitted, stopping now [-ferror-limit=][0m
20 errors generated.
```
cc: @lovek323 @7c6f434c  @dtzWill @primeos
