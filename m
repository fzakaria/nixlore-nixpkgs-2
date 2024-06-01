From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Sat, 01 Jun 2024 10:37:42 +0000
Message-ID: <247828.rc1623199458@nixpkgs.nixlore.dev>
In-Reply-To: <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1623199458
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -124,17 +133,25 @@ in
> [...]
> +        assertion = cfg.settings != null
> +          -> !(hasAttrByPath [ "bind_host" ] cfg.settings);
> +        message = "AdGuard option `settings.bind_host' has been superseded by `services.adguardhome.host'";
> +      }
> +      {
> +        assertion = cfg.settings != null
> +          -> !(hasAttrByPath [ "bind_port" ] cfg.settings);
> +        message = "AdGuard option `settings.bind_host' has been superseded by `services.adguardhome.port'";

There's a typo here.
It should say `bind_port`, I think.
