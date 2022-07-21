From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Thu, 21 Jul 2022 06:37:24 +0000
Message-ID: <181943.rc926304231@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc924176792@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc924176792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r926304231
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -114,6 +114,14 @@ let
>      ++ lib.optional (!(crossMingw && crossStageStatic))
>        "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
>  
> +    # cross-built gcc needs to be tricked as if it is built with headers

Yeah, I agree `nixpkgs`'s linux bootstrap is a bit fragile today. It would certainly not work if we tried to bootstrap glibc from musl bootstrap tools for example (or even from very different glibc), or bootstrap amd64 from i686.

It would be nice to eventually make it work LFS-style where all of stage1 (a bit wider "stage" definition: includes gcc, binutils, glibc and their dependencies) gets built with stage0 alone, and stage2 gets build with stage1 alone. Not sure how many more packages would get pulled in when built like that. Perhaps it's considerably bigger?
