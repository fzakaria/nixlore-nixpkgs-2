From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Thu, 21 Jul 2022 00:06:45 +0000
Message-ID: <181943.rc926144718@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc924176792@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc924176792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r926144718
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

> Mixing code from both usually causes complains about missing symbols that one backend generates as external symbols (and assumes `libssp` to be used) and another implements as builtins (and avoids `libssp`).

This is something that worries me a lot about our current bootstrap process.  We pass `CC=${bootstrap-files}/bin/gcc` when building `${stdenv.cc}/bin/gcc` using gcc's built-in `stage1`/`stage2` process.  So you could think of `${bootstrap-files}/bin/gcc` as "`stage0`" -- it's what compiles `stage1`-gcc.

However the `lib{mpfr,isl,mpc,gmp}.a` which gets linked into `stage2`-gcc were *not* built by `stage1`-gcc.  They were built by `${bootstrap-files}/bin/gcc`.

So far this has been a mostly-theoretical concern, but I've been keeping a [list of worries](https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1170558348) it causes.  You've identified an additional one; thanks!
