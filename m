From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/x11: Respect XCOMPOSECACHE/XDG_DATA_HOME if set in xsession-wrapper
Date: Thu, 01 Oct 2020 19:59:03 +0000
Message-ID: <95019.rc498482236@nixpkgs.nixlore.dev>
In-Reply-To: <95019.rc498473717@nixpkgs.nixlore.dev>
References: <95019@nixpkgs.nixlore.dev> <95019.rc498473717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95019#discussion_r498482236
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -77,8 +77,12 @@ let
> [...]
>        compose_cache="''${XCOMPOSECACHE:-$HOME/.compose-cache}"
> -      rm -rf "$compose_cache"
>        mkdir -p "$compose_cache"
> +      # To avoid accidentally deleting a wrongly set up XCOMPOSECACHE directory,
> +      # defensively try to delete cache *files* only, following the file format specified in
> +      # https://gitlab.freedesktop.org/xorg/lib/libx11/-/blob/master/modules/im/ximcp/imLcIm.c#L330
> +      # sprintf (*res, "%s/%c%d_%03x_%08x_%08x", dir, _XimGetMyEndian(), XIM_CACHE_VERSION, (unsigned int)sizeof (DefTree), hash, hash2);
> +      find "$compose_cache" -maxdepth 1 -regex '.*/[Bl][0-9]+_[0-9]+_[0-9a-f]+_[0-9a-f]+' -delete

You're right - I've taken your improvements onboard and fixed `${findutils}` -> `${pkgs.findutils}`
