From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 14:12:14 +0000
Message-ID: <135570.rc695794283@nixpkgs.nixlore.dev>
In-Reply-To: <135570.rc695681441@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev> <135570.rc695681441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#discussion_r695794283
X-GitHub-Login: happysalada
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

The only reason to use wants would be to allow for the fact that the postgres connection might not be on local but remote. Putting Requires here would not start the grafana instance for people using a remote postgres connection.

So in my opinion since having a `useLocalPostgresql` seems more work, we wouldn't be able to use Require here. Let me know if that doesn't make sense.
