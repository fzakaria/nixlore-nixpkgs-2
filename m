From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Wed, 11 Jan 2023 17:55:43 +0000
Message-ID: <117501.rc1067295654@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc1066951793@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc1066951793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1067295654
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -593,9 +645,11 @@ in {
>  
>      systemd.services.mastodon-streaming = {
>        after = [ "network.target" "mastodon-init-dirs.service" ]
> +        ++ lib.optional redisActuallyCreateLocally "redis-mastodon.service"
>          ++ lib.optional databaseActuallyCreateLocally "postgresql.service"
>          ++ lib.optional cfg.automaticMigrations "mastodon-init-db.service";

Fixed.
