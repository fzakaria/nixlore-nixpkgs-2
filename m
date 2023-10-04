From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 04 Oct 2023 22:45:18 +0000
Message-ID: <251527.rc1346553460@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1344720923@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1344720923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1346553460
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

Found a solution, `-ffreestanding` works around this problem.
I would argue this is a bug in how Clang is packaged for Nix: Clang should not have added glibc to the include paths with `-nostdlibinc`.

Other oddities include that `_FORTIFY_SOURCE` is set, even with `-U_FORTIFY_SOURCE`. Not sure whether that's a bug, but it seems weird.

I think I'm getting close to finishing this patch, but it will require some small changes to TinyGo (like the `-ffreestanding` workaround).
