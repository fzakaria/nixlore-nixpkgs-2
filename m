From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Tue, 19 Jul 2022 23:17:39 +0000
Message-ID: <181943.rc925032351@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc924176792@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc924176792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r925032351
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

> [ I don't like that missing gnustack. I suspect I broke header detection again. Will double-check tomorrow. ]

Oh, that's expected as this was a test on a tree without this PR applied to demonstrate there is no material code generation difference.
