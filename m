From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad A24b building now
Date: Thu, 25 Feb 2021 18:54:26 +0000
Message-ID: <114386.rc583085151@nixpkgs.nixlore.dev>
In-Reply-To: <114386.patch.d1dad9125341@nixpkgs.nixlore.dev>
References: <114386@nixpkgs.nixlore.dev> <114386.patch.d1dad9125341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114386#discussion_r583085151
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -33,37 +118,24 @@ stdenv.mkDerivation rec {
> [...]
> -
> +    rm -rf libraries/source/{enet,miniupnpc,nvtt}
>      # Workaround invalid pkg-config name for mozjs
>      mkdir pkg-config
> -    ln -s ${spidermonkey_38}/lib/pkgconfig/* pkg-config/mozjs-38.pc
>      PKG_CONFIG_PATH="$PWD/pkg-config:$PKG_CONFIG_PATH"
> -
> +    # bash doesn't know die anymore

Is this an upstream packaging issue that we should report?
