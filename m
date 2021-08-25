From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 13:21:53 +0000
Message-ID: <135570.rc695746034@nixpkgs.nixlore.dev>
In-Reply-To: <135570.rc695700483@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev> <135570.rc695700483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#discussion_r695746034
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -6,6 +6,8 @@ let
>    cfg = config.services.grafana;
>    opt = options.services.grafana;
>    declarativePlugins = pkgs.linkFarm "grafana-plugins" (builtins.map (pkg: { name = pkg.pname; path = pkg; }) cfg.declarativePlugins);
> +  useMysql = cfg.database.type == "mysql";
> +  usePostgresql = cfg.database.type == "postgres";

Valid point. In other services there are options to provision a local database (often called `createDatabaseLocally`) which helps infer this behaviour... but no such option exists here, so maybe you should ignore my point and continue with what you're doing.

Sorry for the hassle :heart:
