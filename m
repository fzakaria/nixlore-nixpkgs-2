From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 0ad: fix build by using gcc9Stdenv
Date: Wed, 20 Jan 2021 18:40:00 +0000
Message-ID: <108761.rc561189949@nixpkgs.nixlore.dev>
In-Reply-To: <108761.patch.2ce4aa86d976@nixpkgs.nixlore.dev>
References: <108761@nixpkgs.nixlore.dev> <108761.patch.2ce4aa86d976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108761#discussion_r561189949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
>      # Workaround invalid pkg-config name for mozjs
>      mkdir pkg-config
>      ln -s ${spidermonkey_38}/lib/pkgconfig/* pkg-config/mozjs-38.pc
> -    PKG_CONFIG_PATH="$PWD/pkgconfig:$PKG_CONFIG_PATH"
> +    PKG_CONFIG_PATH="$PWD/pkg-config:$PKG_CONFIG_PATH"

We deliberately left those out because most of the time they where wrong.
