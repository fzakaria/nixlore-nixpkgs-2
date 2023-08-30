From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Wed, 30 Aug 2023 23:27:17 +0000
Message-ID: <247828.rc1310940148@nixpkgs.nixlore.dev>
In-Reply-To: <247828.rc1303552799@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.rc1303552799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1310940148
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -12,23 +13,18 @@ let
> [...]
> +    then cfg.settings // {
> +      http.address = "${cfg.host}:${toString cfg.port}";
> +    } else null;
> +
> +  configFile = pkgs.writeTextFile rec {
>      name = "AdGuardHome.yaml";
> -    text = builtins.toJSON cfg.settings;
> +    text = builtins.readFile (settingsFormat.generate name settings);

Ahh nice didn't know that works.
