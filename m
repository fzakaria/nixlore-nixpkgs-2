From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binutils: symlink libraries and headers for "target" to lib/ and include/
Date: Wed, 01 Feb 2023 00:15:42 +0000
Message-ID: <213662.rc1092619946@nixpkgs.nixlore.dev>
In-Reply-To: <213662.rc1091733444@nixpkgs.nixlore.dev>
References: <213662@nixpkgs.nixlore.dev> <213662.rc1091733444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213662#discussion_r1092619946
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -247,8 +247,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      hasGold = enableGold;
>      isGNU = true;
> -    # Having --enable-plugins is not enough, system has to support dlopen()
> -    hasPluginAPI = enableGold && !stdenv.isDarwin && !stdenv.targetPlatform.isWasi;
> +    # Having --enable-plugins is not enough, system has to support
> +    # dlopen() or equivalent. See config/plugins.m4 and configure.ac
> +    # (around PLUGINS) for cases that support or not support plugins.
> +    hasPluginAPI = enableGold && !stdenv.isDarwin;

Dropped `!stdenv.isDarwin`. Survived the build on `x86_64-darinw` host.
