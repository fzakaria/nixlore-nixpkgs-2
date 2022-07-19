From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Tue, 19 Jul 2022 22:39:15 +0000
Message-ID: <181943.rc925011266@nixpkgs.nixlore.dev>
In-Reply-To: <181943.patch.34636efceda7@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.patch.34636efceda7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r925011266
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -111,9 +111,18 @@ let
>        "--with-mpc=${libmpc}"
>      ]
>      ++ lib.optional (libelf != null) "--with-libelf=${libelf}"
> -    ++ lib.optional (!(crossMingw && crossStageStatic))
> +    ++ lib.optionals (!(crossMingw && crossStageStatic)) [
>        "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
>  
> +      # Without '--with-build-sysroot=' flags non-tative gcc builds like

```suggestion
      # Without '--with-build-sysroot=' flags non-native gcc builds like
```
