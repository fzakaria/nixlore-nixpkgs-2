From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 14 Jul 2023 22:10:07 +0000
Message-ID: <237838.rc1264210332@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1257484974@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1257484974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1264210332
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

hm. Let me refactor these all into just one `flags` option.
