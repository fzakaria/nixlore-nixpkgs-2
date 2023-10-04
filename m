From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 04 Oct 2023 07:20:18 +0000
Message-ID: <251527.rc1345313319@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1344720923@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1344720923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1345313319
X-GitHub-Login: kirillrdy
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

yeah, i am not sure why clang.cc is not enough
