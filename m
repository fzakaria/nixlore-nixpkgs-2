From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Tue, 07 Nov 2023 19:39:38 +0000
Message-ID: <247828.rc1385464349@nixpkgs.nixlore.dev>
In-Reply-To: <247828.rc1384750857@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.rc1384750857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1385464349
X-GitHub-Login: rhoriguchi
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

The problem is the test would still fail, the only way to get this to work is if I backport to an older version for this test.

**Edit**: I used the update script to generate all different versions so the test should run on any platform.
