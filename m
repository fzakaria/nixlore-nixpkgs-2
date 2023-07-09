From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sun, 09 Jul 2023 13:49:46 +0000
Message-ID: <237838.rc1257486671@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1257485379@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1257485379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1257486671
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -36,6 +36,32 @@ let
> [...]
> +        ${cfg.package}/bin/pg_upgrade ${lib.cli.toGNUCommandLineShell {} {
> +          old-datadir = cfg.upgradeFrom.dataDir;
> +          new-datadir = cfg.dataDir;
> +          old-bindir = "${cfg.upgradeFrom.package}/bin";
> +          new-bindir = "${cfg.package}/bin";
> +        }}
> +        popd
> +        touch "${cfg.dataDir}/.post_upgrade" "${cfg.upgradeFrom.dataDir}/.upgraded"

That's a guard for running `vacuumdb` when no upgrade was done. (e.g. clean machine)
