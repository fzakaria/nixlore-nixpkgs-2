From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: fix start services
Date: Wed, 26 Oct 2022 12:59:39 +0000
Message-ID: <197893.rc1005645790@nixpkgs.nixlore.dev>
In-Reply-To: <197893.patch.e6e7bbb62c4b@nixpkgs.nixlore.dev>
References: <197893@nixpkgs.nixlore.dev> <197893.patch.e6e7bbb62c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197893#discussion_r1005645790
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -529,11 +532,13 @@ in {
> [...]
> +        ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else [])
> +        ++ (if cfg.automaticMigrations then [ "mastodon-init-db.service" ] else []);
> +      requires = [ "mastodon-init-dirs.service" ]
>          ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else [])
> -        ++ (if cfg.automaticMigrations then [ "mastodon-init-db.service" ] else [ "mastodon-init-dirs.service" ]);
> +        ++ (if cfg.automaticMigrations then [ "mastodon-init-db.service" ] else []);
>        description = "Mastodon web";
> -      wantedBy = [ "multi-user.target" ];

I think now nothing gets started at all?

I think we should keep `wantedBy = [ "multi-user.target" ];` for mastodon-web, mastodon-sidekiq and mastodon-streaming. Like [upstream does](https://github.com/mastodon/mastodon/tree/main/dist).

My recommendation was only for mastodon-init-dirs and mastodon-init-db
