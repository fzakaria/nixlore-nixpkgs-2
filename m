From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: handle database creation better
Date: Sat, 24 Jun 2023 09:51:24 +0000
Message-ID: <238625.rc1240670904@nixpkgs.nixlore.dev>
In-Reply-To: <238625.rc1234513056@nixpkgs.nixlore.dev>
References: <238625@nixpkgs.nixlore.dev> <238625.rc1234513056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238625#discussion_r1240670904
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

Ah, so you tried and then the parsing failed on startup, is that correct ? If thats the case, then youre right, where you have it is most likely the best place for it.

Also did you try without specifying the host and the user, it should work (the host is definitely the default, and the user should be omittable too)
