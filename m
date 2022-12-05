From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Mon, 05 Dec 2022 16:40:25 +0000
Message-ID: <117126.rc1039830881@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1029695527@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1029695527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1039830881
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

I also looked into it and it seems like there is no way to just provide a file with a password in it to postgresql. Only supported way seems to be the pgpassfile syntax. Let's leave it like this then :+1:
