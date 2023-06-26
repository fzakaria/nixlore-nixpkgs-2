From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: handle database creation better
Date: Mon, 26 Jun 2023 22:14:38 +0000
Message-ID: <238625.rc1242870099@nixpkgs.nixlore.dev>
In-Reply-To: <238625.rc1234513056@nixpkgs.nixlore.dev>
References: <238625@nixpkgs.nixlore.dev> <238625.rc1234513056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238625#discussion_r1242870099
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

@n3oney thanks for the clarification!
The current implementation does work, there is no doubt about that, I just think it's a bit confusing to have defaults in 2 places.
I had indeed missed that database.uri and settings.database.uri are very different.
how about adding this line 84 then ?
```
      services.lemmy.database.uri = mkIf (cfg.databse.createLocally) (mkDefault "postgres:///lemmy?host=/run/postgresql&user=lemmy");
```

The intent is just to try to keep the defaults together so that if someone wants to debug, they don't need to look in too many places.

Sorry for my late answer on that, I was travelling.

btw, someone is making a PR on top of this one to keep the secrets out of the nix store. Let me know if you are interested in reviewing that one too.
