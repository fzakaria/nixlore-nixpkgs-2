From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sat, 22 Jul 2023 13:39:42 +0000
Message-ID: <237838.rc1271297602@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1270940068@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1270940068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1271297602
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

> I'll just mention that this feels like a "one more lane will fix it" situation

I don't think we're inducing demand, and if we do, it's a good thing.
A type for non-read-only system paths would make a lot of sense to me. (although that's not this use case)

In this specific instance though, we shouldn't ask for a bindir, but just a package, or even better, don't ask anything at all because it's better to track this in the system state where the data lives.
