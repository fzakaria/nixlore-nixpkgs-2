From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntopng: bump, use a separate user and redis instance
Date: Sat, 19 Feb 2022 10:53:51 +0000
Message-ID: <159538.rc810477237@nixpkgs.nixlore.dev>
In-Reply-To: <159538.rc810463710@nixpkgs.nixlore.dev>
References: <159538@nixpkgs.nixlore.dev> <159538.rc810463710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159538#discussion_r810477237
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntopng.nix b/nixos/modules/services/networking/ntopng.nix
> @@ -64,6 +72,23 @@ in
> [...]
> +        example = literalExpression "config.services.redis.ntopng.unixSocket";
> +        description = ''
> +          Redis address - may be a Unix socket or a network host and port.
> +        '';
> +      };
> +
> +      redis.createInstance = mkOption {
> +        type = types.nullOr types.str;

It has one [here](https://github.com/NixOS/nixpkgs/pull/159538/commits/249c38532449ebcb8c5d3f814049f98cad3cd190#diff-89bb9a9988f12cbf17c0ea5dd3e856e5b347ff33913ec9820878e93bc9f5aa2cR125), but it depends on `system.stateVersion`. Not sure how to best express dynamic defaults like this -- we can also put it into `default` here, but it will always be equal to `"ntopng"` in documentation. What do you think?
