From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/x11: Respect XCOMPOSECACHE/XDG_DATA_HOME if set in xsession-wrapper
Date: Tue, 29 Sep 2020 07:29:16 +0000
Message-ID: <95019.rc496476512@nixpkgs.nixlore.dev>
In-Reply-To: <95019.rc496076844@nixpkgs.nixlore.dev>
References: <95019@nixpkgs.nixlore.dev> <95019.rc496076844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95019#discussion_r496476512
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

Or we could require that `$XCOMPOSECACHE` contains at least the string 'compose' to remove it, which is less safe/universal but an easy heuristic?
