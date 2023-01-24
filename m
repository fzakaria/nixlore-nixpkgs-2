From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/teeworlds: migrate to rfc42 settings
Date: Tue, 24 Jan 2023 18:18:13 +0000
Message-ID: <185492.rc1085716798@nixpkgs.nixlore.dev>
In-Reply-To: <185492.patch.f831afe48c4e@nixpkgs.nixlore.dev>
References: <185492@nixpkgs.nixlore.dev> <185492.patch.f831afe48c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185492#discussion_r1085716798
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
> @@ -1,96 +1,116 @@
> [...]
> +          sv_map = "ctf1";
> +          sv_gametype = "ctf";
> +        }
> +      '';
> +      description = lib.mdDoc ''
> +        See [Teeworlds Documentation](https://www.teeworlds.com/?page=docs&wiki=server_settings) for all configuration options.
> +      '';
> +      type = lib.types.submodule {

This needs a `freeformType`. Probably something like `attrsOf (nullOr (oneOf [ str int bool ]))`. `bool` should be mapped to 0/1, `null` shouldn't be emitted.
