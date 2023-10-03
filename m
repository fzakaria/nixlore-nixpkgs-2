From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 03 Oct 2023 20:47:14 +0000
Message-ID: <251527.rc1344720923@nixpkgs.nixlore.dev>
In-Reply-To: <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1344720923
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

Kind of unrelated to this PR, but can somebody please explain why this hack is needed?

I looked into it, and it appears that Nix separates the Clang compiler from the include files that it needs. Hence why Clang can't find them. These include files are not just some library that could be added, they are required for the compiler to work correctly. Instead, it looks like these header files are stored in a separate resource directory with a clang wrapper.

I'm sure there's a reason for this, but it doesn't make a lot of sense to me. It would help to know why it works like this so that TinyGo can perhaps better adapt to the Nix ecosystem.
