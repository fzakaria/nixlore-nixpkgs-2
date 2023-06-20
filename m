From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: handle database creation better
Date: Tue, 20 Jun 2023 00:33:35 +0000
Message-ID: <238625.rc1234572433@nixpkgs.nixlore.dev>
In-Reply-To: <238625.rc1234513056@nixpkgs.nixlore.dev>
References: <238625@nixpkgs.nixlore.dev> <238625.rc1234513056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238625#discussion_r1234572433
X-GitHub-Login: happysalada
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

The idea is not to modify the environment variable directly but the database.uri
The line i referenced sets all the default parameters for the database. We could add another line there defining "uri"
Then this environment variable gets defined automatically

Let me know if it makes sense.
