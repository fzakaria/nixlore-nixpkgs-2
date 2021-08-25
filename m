From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 13:05:04 +0000
Message-ID: <135570.rc695731628@nixpkgs.nixlore.dev>
In-Reply-To: <135570.rc695681441@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev> <135570.rc695681441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#discussion_r695731628
X-GitHub-Login: leona-ya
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

I think `Wants` is not correct here.

In the reference of the `Wants` option it says
```
Units listed in this option will be started if the configuring unit is. However, if the listed units fail to start or cannot be added to the transaction, this has no impact on the validity of the transaction as a whole, and this unit will still be started. This is the recommended way to hook the start-up of one unit to the start-up of another unit.
```

As I understand it, if we specify `Wants=postgresql.service` in the grafana unit, the grafana unit would try to start the postgresql service  regardless of whether it's disabled or not. When just using `After`, the grafana unit will be started after postgresql if the postgresql service is enabled.

`services.gitea` also only uses `After`: https://github.com/NixOS/nixpkgs/blob/99d8d553da44fb065f9cb8bb54e2e93b85417fab/nixos/modules/services/misc/gitea.nix#L459
