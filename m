From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 11:59:39 +0000
Message-ID: <135570.rc695681441@nixpkgs.nixlore.dev>
In-Reply-To: <135570.patch.44e8d7125842@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev> <135570.patch.44e8d7125842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#discussion_r695681441
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -635,7 +637,7 @@ in {
>      systemd.services.grafana = {
>        description = "Grafana Service Daemon";
>        wantedBy = ["multi-user.target"];
> -      after = ["networking.target"];
> +      after = ["networking.target"] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";

I don't know the systemd behavior here from memory, but have you checked what'll happen if `postgresql.service` doesn't exist (i.e. when using postgres for grafana, but connecting to a database instance on a different machine)?
