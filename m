From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: handle database creation better
Date: Sun, 25 Jun 2023 18:56:51 +0000
Message-ID: <238625.rc1241264532@nixpkgs.nixlore.dev>
In-Reply-To: <238625.rc1234513056@nixpkgs.nixlore.dev>
References: <238625@nixpkgs.nixlore.dev> <238625.rc1234513056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238625#discussion_r1241264532
X-GitHub-Login: n3oney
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

@happysalada I think you're confusing `services.lemmy.database.uri` and `services.lemmy.settings.database.uri`
The latter will put the uri in the json settings file, which does **not** get picked up by `lemmy-server`.

Setting the former is what is required.

Take a look at this:

![image](https://github.com/NixOS/nixpkgs/assets/30625554/d6bf3e8d-6124-4688-a02a-4380bc535281)
![image](https://github.com/NixOS/nixpkgs/assets/30625554/c8646cb0-7172-4b95-8109-824f87514689)


and now, with the current implementation of this PR:
![image](https://github.com/NixOS/nixpkgs/assets/30625554/644eb3e3-e6d7-4d5f-a881-f28b5ff4d496)
(no `database.uri` set)
![image](https://github.com/NixOS/nixpkgs/assets/30625554/b6d2b837-40c9-4c55-8f06-703606c4dfaf)
site works fine
