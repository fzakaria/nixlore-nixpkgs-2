From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 12:27:41 +0000
Message-ID: <135570.rc695701447@nixpkgs.nixlore.dev>
In-Reply-To: <135570.rc695681441@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev> <135570.rc695681441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#discussion_r695701447
X-GitHub-Login: aanderse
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

It would still work - see https://github.com/NixOS/nixpkgs/commit/9b970d07f384f31737cb3d598913aba16dbc59bb#diff-c4e76be6d8d687a02103da358697dd78a98738f3a1bc20c52b3a00fbccf2e6a9 for an example.

That being said... see my above comment about checking the host as well to confirm it is a local connection, because the reason you mention.
