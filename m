From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/x11: Respect XCOMPOSECACHE/XDG_DATA_HOME if set in xsession-wrapper
Date: Tue, 29 Sep 2020 07:23:03 +0000
Message-ID: <95019.rc496472923@nixpkgs.nixlore.dev>
In-Reply-To: <95019.rc496076844@nixpkgs.nixlore.dev>
References: <95019@nixpkgs.nixlore.dev> <95019.rc496076844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95019#discussion_r496472923
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -72,22 +77,19 @@ let
> [...]
>        # Speed up application start by 50-150ms according to
>        # http://kdemonkey.blogspot.nl/2008/04/magic-trick.html
> -      rm -rf "$HOME/.compose-cache"
> -      mkdir "$HOME/.compose-cache"
> +      compose_cache="''${XCOMPOSECACHE:-$HOME/.compose-cache}"
> +      rm -rf "$compose_cache"
> +      mkdir "$compose_cache"
> +      unset compose_cache

Yeah, that makes sense.
I looked into the internals of libX11 to see what file(s) are to be expected, in particular https://gitlab.freedesktop.org/xorg/lib/libx11/-/blob/master/modules/im/ximcp/imLcIm.c#L330 and at the cost of fragility it seems we could use
```
# sprintf (*res, "%s/%c%d_%03x_%08x_%08x", dir, _XimGetMyEndian(), XIM_CACHE_VERSION, (unsigned int)sizeof (DefTree), hash, hash2);
find "$compose_cache" -maxdepth 1 -regex '.*/[Bl][0-9]+_[0-9]+_[0-9a-f]+_[0-9a-f]+' -delete
```
and leave the directory itself alone. Should be pretty safe, but it's also rather magical/ugly and it could just stop working (although that part of the code is ancient and hasn't been changed in ages).
