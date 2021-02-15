From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: enable sandbox mode
Date: Mon, 15 Feb 2021 16:55:58 +0000
Message-ID: <113100.rc576323754@nixpkgs.nixlore.dev>
In-Reply-To: <113100.patch.60f74de96f3d@nixpkgs.nixlore.dev>
References: <113100@nixpkgs.nixlore.dev> <113100.patch.60f74de96f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113100#discussion_r576323754
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -392,8 +389,39 @@ in
> [...]
> +            # User and group
> +            User = "postgres";
> +            Group = "postgres";
> +            # Runtime directory and mode
> +            RuntimeDirectory = "postgresql";
> +            RuntimeDirectoryMode = "0755";
> +            # Access write directories
> +            ReadWritePaths = [ cfg.dataDir ];

I'd only set this if `dataDir` is not in `/var/lib/postgresql`, because we already use `StateDirectory` (see a few lines below) for this.
