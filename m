From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 21:29:03 +0000
Message-ID: <237838.rc1271123247@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1270940068@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1270940068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1271123247
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -36,6 +43,104 @@ let
> [...]
> +              description = lib.mdDoc ''
> +                The desired destination for the upgraded data directory.
> +                See the [pg_upgrade docs](https://www.postgresql.org/docs/current/pgupgrade.html).
> +              '';
> +            };
> +
> +            old-bindir = mkOption {
> +              type = types.path;

> I'll just mention that this feels like a "one more lane will fix it" situation

Still curious in what @roberth has to say about this, but fwiw for me the most important thing is to not use `types.path` here because that can become a source of hard to grasp errors easily.
