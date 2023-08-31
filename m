From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Reload (not restart) when only .network units change
Date: Thu, 31 Aug 2023 16:24:52 +0000
Message-ID: <249643.rc1311893876@nixpkgs.nixlore.dev>
In-Reply-To: <249643.rc1302675545@nixpkgs.nixlore.dev>
References: <249643@nixpkgs.nixlore.dev> <249643.rc1302675545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249643#discussion_r1311893876
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2812,9 +2812,15 @@ let
> [...]
>        environment.etc."systemd/networkd.conf" = renderConfig cfg.config;
>  
> -      systemd.services.systemd-networkd = {
> +      systemd.services.systemd-networkd = let
> +        isReloadableUnitFileName = unitFileName: strings.hasSuffix ".network" unitFileName;
> +        reloadableUnitFiles = attrsets.filterAttrs (k: v: isReloadableUnitFileName k) unitFiles;
> +        nonReloadableUnitFiles = attrsets.filterAttrs (k: v: !isReloadableUnitFileName k) unitFiles;
> +        unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);

Updated.
