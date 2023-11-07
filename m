From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Tue, 07 Nov 2023 21:42:20 +0000
Message-ID: <247828.rc1385619864@nixpkgs.nixlore.dev>
In-Reply-To: <247828.rc1384750857@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.rc1384750857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1385619864
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -12,24 +13,16 @@ let
> [...]
> -    name = "AdGuardHome.yaml";
> -    text = builtins.toJSON cfg.settings;
> -    checkPhase = "${pkgs.adguardhome}/bin/adguardhome -c $out --check-config";
> -  };
> -  defaultBindPort = 3000;
> +  settings = if (cfg.settings != null)
> +    then cfg.settings // {
> +      http.address = "${cfg.host}:${toString cfg.port}";

My idea for the test case was a bit different, I've added a comment below. Sorry for the miscommunication.
