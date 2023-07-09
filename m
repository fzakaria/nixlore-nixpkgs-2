From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sun, 09 Jul 2023 13:38:23 +0000
Message-ID: <237838.rc1257484974@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1257484974
X-GitHub-Login: SuperSandro2000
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

There is no way to supply --link here which significantly speeds things up. Also other settings cannot be set. We should make a freeform setting type to supply more things and set the existing parameters per default.
