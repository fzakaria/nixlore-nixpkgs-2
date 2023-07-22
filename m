From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sat, 22 Jul 2023 08:09:26 +0000
Message-ID: <237838.rc1271266007@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1270940068@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1270940068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1271266007
X-GitHub-Login: roberth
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

Never write an absolute path literal.
