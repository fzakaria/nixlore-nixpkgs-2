From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/x11: Respect XCOMPOSECACHE/XDG_DATA_HOME if set in xsession-wrapper
Date: Mon, 28 Sep 2020 22:23:50 +0000
Message-ID: <95019.rc496269190@nixpkgs.nixlore.dev>
In-Reply-To: <95019.rc496076844@nixpkgs.nixlore.dev>
References: <95019@nixpkgs.nixlore.dev> <95019.rc496076844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95019#discussion_r496269190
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

Thanks for reviewing!
The `rm` has been there since the time the trick was introduced in nixpkgs in 3b3dc83902a0d1c7735f112a8bd97bd5adaf8efb, and from 56e5b35f2e75925612268a2ee3fe6169abcf8517 it seems wiping the dir is actually necessary for it to work?
