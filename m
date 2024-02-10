From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sat, 10 Feb 2024 09:33:14 +0000
Message-ID: <245155.rc1485032327@nixpkgs.nixlore.dev>
In-Reply-To: <245155.rc1484730183@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.rc1484730183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1485032327
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -654,6 +613,50 @@ in {
> [...]
> +              else if cfg.settings.dbtype == "sqlite" then null
> +              else "localhost";
> +            '';
> +            example = "localhost:5000";
> +            description = lib.mdDoc ''
> +              Database host (+port) or socket path. Defaults to the correct unix socket
> +              instead if `services.nextcloud.database.createLocally` is true and
> +              `services.nextcloud.settings.dbtype` is either `pgsql` or

What do you mean with linkable?
