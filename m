From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binutils: symlink libraries and headers for "target" to lib/ and include/
Date: Tue, 31 Jan 2023 10:28:47 +0000
Message-ID: <213662.rc1091733444@nixpkgs.nixlore.dev>
In-Reply-To: <213662.patch.b73942bc8e5b@nixpkgs.nixlore.dev>
References: <213662@nixpkgs.nixlore.dev> <213662.patch.b73942bc8e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213662#discussion_r1091733444
X-GitHub-Login: alyssais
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

I think we should drop the `&& !stdenv.isDarwin` here, as it looks like you _could_ opt in to building the plugin API on Darwin (Homebrew does it). We just disable it by default in `enableGold`.
