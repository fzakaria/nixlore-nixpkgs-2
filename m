From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Add support for PostgreSQL in database.createLocally
Date: Thu, 13 Apr 2023 11:03:15 +0000
Message-ID: <225196.rc1165365764@nixpkgs.nixlore.dev>
In-Reply-To: <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
References: <225196@nixpkgs.nixlore.dev> <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225196#discussion_r1165365764
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -352,12 +352,15 @@ in {
>        };
>        dbhost = mkOption {
>          type = types.nullOr types.str;
> -        default = "localhost";
> +        default = if cfg.database.createLocally then (if cfg.config.dbtype == "pgsql" then "/run/postgresql" else "localhost") else null;
> +        defaultText = ''if config.services.nextcloud.database.createLocally
> +          then (if config.services.nextcloud.config.dbtype == "pgsql" then "/run/postgresql"
> +          else "localhost") else null'';

This will look completely malformed in the rendered docs, see
![2023-04-13_13h02m09s_screenshot](https://user-images.githubusercontent.com/6025220/231739426-88a14340-27d3-4a4e-aaa8-b5306d5fc271.png)

Note: you can test the result by running `nix-build nixos/release.nix -A manualHTML.x86_64-linux` and then `xdg-open result/share/doc/nixos/index.html`.
