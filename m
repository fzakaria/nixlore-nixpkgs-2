From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for darwin
Date: Thu, 03 Aug 2023 07:08:33 +0000
Message-ID: <246898.rc1282746341@nixpkgs.nixlore.dev>
In-Reply-To: <246898.rc1282672730@nixpkgs.nixlore.dev>
References: <246898@nixpkgs.nixlore.dev> <246898.rc1282672730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246898#discussion_r1282746341
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -67,7 +86,7 @@ stdenv.mkDerivation rec {
>        their own mods, texture packs, saves, etc) and helps you manage them and
>        their associated options with a simple interface.
>      '';
> -    platforms = platforms.linux;
> +    platforms = with platforms; linux ++ darwin;

i'm not sure if that's the best idea without knowing if the current expression will actually build on those other platforms - mainly bsd and cygwin. definitely something to look into for a future pr though
