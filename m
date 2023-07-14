From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 14 Jul 2023 21:59:34 +0000
Message-ID: <237838.rc1264205135@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1257484974@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1257484974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1264205135
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -36,6 +36,32 @@ let
> [...]
> +
> +        pushd "${cfg.upgradeFrom.dataDir}"
> +        ${cfg.package}/bin/pg_upgrade ${lib.cli.toGNUCommandLineShell {} {
> +          old-datadir = cfg.upgradeFrom.dataDir;
> +          new-datadir = cfg.dataDir;
> +          old-bindir = "${cfg.upgradeFrom.package}/bin";
> +          new-bindir = "${cfg.package}/bin";
> +        }}

Ok I added an `extraFlags` option (and used it in the upgrade test) but I'm not sure it entirely matches https://www.postgresql.org/docs/current/pgupgrade.html

What do you think?
