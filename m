From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Fri, 06 Oct 2023 15:16:42 +0000
Message-ID: <251527.rc1348862036@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1344720923@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1344720923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1348862036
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

Reported two Clang bugs: https://github.com/NixOS/nixpkgs/issues/259386 https://github.com/NixOS/nixpkgs/issues/259397

Most other issues have simple workarounds (and may or may not be an actual bug).
