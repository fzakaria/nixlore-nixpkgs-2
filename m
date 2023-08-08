From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Tue, 08 Aug 2023 09:00:09 +0000
Message-ID: <247828.rc1286825384@nixpkgs.nixlore.dev>
In-Reply-To: <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1286825384
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -12,23 +13,19 @@ let
>      "--config /var/lib/AdGuardHome/AdGuardHome.yaml"
>    ] ++ cfg.extraArgs);
>  
> -  configFile = pkgs.writeTextFile {
> +  settings = if (cfg.settings != null)

I was actually quite happy with being able to remove all explicit/external options that influence `cfg.settings`, but I can see that it makes sense to provide a minimal stable interface here.
