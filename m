From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Thu, 21 Jul 2022 00:06:41 +0000
Message-ID: <181943.rc926144698@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc924176792@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc924176792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r926144698
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -114,6 +114,14 @@ let
>      ++ lib.optional (!(crossMingw && crossStageStatic))
>        "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
>  
> +    # cross-built gcc needs to be tricked as if it is built with headers

> Could it be that `mips` has no target specific code at all and always falls back to generic `libssp` code?

> That means mips does not have any special stack protector code (TIL).

Awesome, this explains everything!  Please mark this thread resolved.
