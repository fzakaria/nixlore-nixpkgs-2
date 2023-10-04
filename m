From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 04 Oct 2023 20:15:19 +0000
Message-ID: <251527.rc1346409598@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1344720923@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1344720923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1346409598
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

I think I found a solution (in short, by using `clangUseLLVM`). If that works, I'll make a separate PR.
