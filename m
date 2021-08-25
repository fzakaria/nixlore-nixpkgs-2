From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 12:26:23 +0000
Message-ID: <135570.rc695700483@nixpkgs.nixlore.dev>
In-Reply-To: <135570.patch.44e8d7125842@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev> <135570.patch.44e8d7125842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#discussion_r695700483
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

Would be nice if you could check the host this is connecting to as well to really confirm that it is a local connection and this `after` makes sense.
