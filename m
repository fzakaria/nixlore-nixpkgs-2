From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntopng: bump, use a separate user and redis instance
Date: Sat, 19 Feb 2022 11:04:15 +0000
Message-ID: <159538.rc810478228@nixpkgs.nixlore.dev>
In-Reply-To: <159538.rc810463710@nixpkgs.nixlore.dev>
References: <159538@nixpkgs.nixlore.dev> <159538.rc810463710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159538#discussion_r810478228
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

After some thought, I changed this to have `if` in `default`, with a note in description that old `stateVersion` uses a different default. Seems cleaner.
