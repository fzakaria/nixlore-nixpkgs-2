From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 14:24:12 +0000
Message-ID: <135570.rc695806069@nixpkgs.nixlore.dev>
In-Reply-To: <135570.rc695681441@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev> <135570.rc695681441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#discussion_r695806069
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

I made a mistake in my comment: I said "services.gitea also only uses Wants", but meant "services.gitea also only uses After".

---

It's correct that we can't use `Require` without a check if the database runs on the same host. As far as I understood After/Wants/Require we only need After and not Wants or Require. I think that both "Wants" and "Require" are not right for our use case, because we don't want the grafana service to influence the postgresql service (see my last comment in this thread).
