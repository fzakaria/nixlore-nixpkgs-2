From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 13:13:00 +0000
Message-ID: <135570.rc695738282@nixpkgs.nixlore.dev>
In-Reply-To: <135570.rc695700483@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev> <135570.rc695700483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#discussion_r695738282
X-GitHub-Login: leona-ya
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

I know there are four (to five) possibilities how to connect to a local postgresql instance:
* /run/postgresql
* /var/run/postgresql
* [::1}:${services.postgresql.port}
* 127.0.0.1:${services.postgresql.port}

and possible the unix socket address could be custom.
I don't really know about mysql.

I don't know if the benefits make up for the complexity.
