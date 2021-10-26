From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 26 Oct 2021 09:25:16 +0000
Message-ID: <117126.rc736333192@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r736333192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -472,8 +472,19 @@ in {
> [...]
>  
>      systemd.services.mastodon-init-db = lib.mkIf cfg.automaticMigrations {
> -      script = ''
> +      script = lib.optionalString (!databaseActuallyCreateLocally) ''
> +        umask 077
> +
> +        export PGPASSFILE
> +        PGPASSFILE=/tmp/pgpasswd$$

Please use mktemo
