From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: handle database creation better
Date: Tue, 20 Jun 2023 10:40:59 +0000
Message-ID: <238625.rc1235078282@nixpkgs.nixlore.dev>
In-Reply-To: <238625.rc1234513056@nixpkgs.nixlore.dev>
References: <238625@nixpkgs.nixlore.dev> <238625.rc1234513056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238625#discussion_r1235078282
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -202,7 +202,7 @@ in
>  
>          environment = {
>            LEMMY_CONFIG_LOCATION = "${settingsFormat.generate "config.hjson" cfg.settings}";
> -          LEMMY_DATABASE_URL = mkIf (cfg.database.uri != null) cfg.database.uri;
> +          LEMMY_DATABASE_URL = if cfg.database.uri != null then cfg.database.uri else (mkIf (cfg.database.createLocally) "postgres:///lemmy?host=/run/postgresql&user=lemmy");

was this what you were referring to?

```diff
database = mapAttrs (name: mkDefault) {
          user = "lemmy";
          host = "/run/postgresql";
          port = 5432;
          database = "lemmy";
          pool_size = 5;
+         uri = if cfg.database.uri != null then cfg.database.uri else (mkIf (cfg.database.createLocally) "postgres:///lemmy?host=/run/postgresql&user=lemmy");
        };
