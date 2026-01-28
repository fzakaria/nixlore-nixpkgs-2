From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Wed, 28 Jan 2026 18:59:39 +0000
Message-ID: <225601.rc2738089604@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc2732307295@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc2732307295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2738089604
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,565 @@
> [...]
> +              description = ''
> +                Set a router bandwidth limit: integer in KBps or alias.
> +                Note that integer bandwidth will be rounded.
> +                If not set, i2pd defaults to `32KBps`.
> +              '';
> +            };
> +          };
> +          config = mapAttrsRecursive (_: mkDefault) {

From [nixos manual on submodules](https://nixos.org/manual/nixos/stable/#section-option-types-submodule):

> Submodule is a very powerful type that defines a set of sub-options that are handled like a separate module.

So "config" attribute probably originates there. As for default attribute, it seems to just be completely replaced by user definition, instead of being merged with it.

The default values are carried over from the old module, they seem to be reasonable.
