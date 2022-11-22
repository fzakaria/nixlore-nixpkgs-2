From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 22 Nov 2022 18:31:29 +0000
Message-ID: <117126.rc1029695527@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1029695527
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -511,7 +554,16 @@ in {
>      };
>  
>      systemd.services.mastodon-init-db = lib.mkIf cfg.automaticMigrations {
> -      script = ''
> +      script = lib.optionalString (!databaseActuallyCreateLocally) ''

I really don't like the additional shell code here. Can't we replace this with some additions to systemd.services.mastodon-init-db.environment?
