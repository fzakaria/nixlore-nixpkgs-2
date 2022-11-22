From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 22 Nov 2022 19:22:19 +0000
Message-ID: <117126.rc1029737800@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1029695527@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1029695527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1029737800
X-GitHub-Login: Izorkin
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

I haven't found any other variants. And storing the database password in a variable is not secure.
