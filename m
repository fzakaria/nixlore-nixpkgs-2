From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/x11: Respect XCOMPOSECACHE/XDG_DATA_HOME if set in xsession-wrapper
Date: Sat, 27 Feb 2021 16:00:35 +0000
Message-ID: <95019.rc584149062@nixpkgs.nixlore.dev>
In-Reply-To: <95019.patch.580cf02c1967@nixpkgs.nixlore.dev>
References: <95019@nixpkgs.nixlore.dev> <95019.patch.580cf02c1967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95019#discussion_r584149062
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -64,22 +69,23 @@ let
> [...]
> -      rm -rf "$HOME/.compose-cache"
> -      mkdir "$HOME/.compose-cache"
> +      compose_cache="''${XCOMPOSECACHE:-$HOME/.compose-cache}"
> +      mkdir -p "$compose_cache"
> +      # To avoid accidentally deleting a wrongly set up XCOMPOSECACHE directory,
> +      # defensively try to delete cache *files* only, following the file format specified in
> +      # https://gitlab.freedesktop.org/xorg/lib/libx11/-/blob/master/modules/im/ximcp/imLcIm.c#L330
> +      # sprintf (*res, "%s/%c%d_%03x_%08x_%08x", dir, _XimGetMyEndian(), XIM_CACHE_VERSION, (unsigned int)sizeof (DefTree), hash, hash2);

Is this an upstream source line reference?
