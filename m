From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/x11: Respect XCOMPOSECACHE/XDG_DATA_HOME if set in xsession-wrapper
Date: Mon, 28 Sep 2020 16:22:15 +0000
Message-ID: <95019.rc496076844@nixpkgs.nixlore.dev>
In-Reply-To: <95019.patch.580cf02c1967@nixpkgs.nixlore.dev>
References: <95019@nixpkgs.nixlore.dev> <95019.patch.580cf02c1967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95019#discussion_r496076844
X-GitHub-Login: hmenke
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

I'd just make this
```suggestion
      mkdir -p "''${XCOMPOSECACHE:-$HOME/.compose-cache}"
```
and let the user worry about errors instead of unconditionally nuking whatever is already there.

Otherwise LGTM!
