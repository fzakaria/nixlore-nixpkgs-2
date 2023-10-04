From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 04 Oct 2023 22:19:51 +0000
Message-ID: <251527.rc1346535660@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1344720923@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1344720923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1346535660
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/0002-Add-clang-header-path.patch b/pkgs/development/compilers/tinygo/0002-Add-clang-header-path.patch
> @@ -18,38 +12,35 @@ index 121398fa..a589988b 100644
> [...]
> -@@ -30,7 +30,7 @@ var Picolibc = Library{
> - 			"-D_IEEE_LIBM",
> +@@ -32,7 +32,7 @@ var Picolibc = Library{
>   			"-D__OBSOLETE_MATH_FLOAT=1", // use old math code that doesn't expect a FPU
>   			"-D__OBSOLETE_MATH_DOUBLE=0",
> + 			"-D_WANT_IO_C99_FORMATS",
>  -			"-nostdlibinc",
>  +			"-isystem", "@clang_include@",

Update: something really weird is going on. When I print the include directories with `clangUseLLVM` (with `-nostdlibinc`!), I get the following:
```
clang -cc1 version 16.0.6 based upon LLVM 16.0.6 default target aarch64-unknown-linux-gnu
ignoring duplicate directory "/nix/store/piwif913w2slay6q55fksn1s8daa33yl-clang-wrapper-16.0.6/resource-root/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/yh32viillh54nzkpjg5l9lp7hf9qd0yb-libcxxabi-16.0.6-dev/include/c++/v1
 /nix/store/m4px2kkbbagssj1xc3kc0v6v196xlwbb-llvm-16.0.6-dev/include
 /nix/store/jsrlspcxav6v54m0xh646jjj6a9p6bk4-ncurses-6.4-dev/include
 /nix/store/zyfjchsf19zlnlj33pw9kikrrv3j6zhs-zlib-1.3-dev/include
 /nix/store/45r30i1q1fp8i19ka7lfdn9qj2fbxhcp-clang-16.0.6-dev/include
 /nix/store/piwif913w2slay6q55fksn1s8daa33yl-clang-wrapper-16.0.6/resource-root/include
 /nix/store/dsiqnmrwxd1lyxhszzqppnx2rcfq8c9l-glibc-2.37-8-dev/include
End of search list.
```
So even with `-nostdlibinc` it still includes glibc?? I explicitly _do not want_ to add glibc to the include path, hence my use of `-nostdlibinc`. But the Nix version of Clang doesn't respect that (while it works on every other OS I've tried).
