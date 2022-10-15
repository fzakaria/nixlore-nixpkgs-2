From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 15 Oct 2022 15:22:36 +0000
Message-ID: <191768.rc996319609@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996080981@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996080981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996319609
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -377,390 +268,945 @@ in {
> [...]
> 
>      systemd.services.grafana = {
>        description = "Grafana Service Daemon";
>        wantedBy = ["multi-user.target"];
>        after = ["networking.target"] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";
> -      environment = {
> -        QT_QPA_PLATFORM = "offscreen";
> -      } // mapAttrs' (n: v: nameValuePair "GF_${n}" (toString v)) envOptions;

Actually, removing QT_QPA_PLATFORM was accidental. I did some digging and found out that the fix was needed for `phantomjs`, which was used for rendering and [was deprecated in Grafana 7](https://grafana.com/docs/grafana/v9.0/whatsnew/whats-new-in-v7-0/#breaking-change---phantomjs-removed). So that means that the fix does nothing and no longer needed. Neat!
