From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 06 Dec 2022 07:26:14 +0000
Message-ID: <117126.rc1040590237@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1040120807@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1040120807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1040590237
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -541,9 +577,18 @@ in {
> [...]
>        '';
>        path = [ cfg.package pkgs.postgresql ];
> -      environment = env;
> +      environment = env // (if (!databaseActuallyCreateLocally)
> +        then {
> +          PGHOST = cfg.database.host;
> +          PGUSER = cfg.database.user;
> +        }

Fixed.
