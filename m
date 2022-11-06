From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 06 Nov 2022 23:15:17 +0000
Message-ID: <198470.rc1014910720@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1014908070@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1014908070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1014910720
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -13,7 +13,12 @@ let
>    phpPackage = cfg.phpPackage.buildEnv {
>      extensions = { enabled, all }:
>        (with all;
> -        enabled
> +        # disable default openssl extension
> +        (lib.filter (e: e != cfg.phpPackage.extensions.openssl) enabled)

We definitely can
