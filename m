From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Sat, 08 Oct 2022 11:23:09 +0000
Message-ID: <161124.rc990629515@nixpkgs.nixlore.dev>
In-Reply-To: <161124.rc990368111@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev> <161124.rc990368111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#discussion_r990629515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -383,8 +383,15 @@ in
> [...]
> +
> +      checkAllErrors = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = lib.mdDoc ''
> +          If enabled (the default), checks the nix.conf parsing for any kind of error. When disabled, only unknown settings are checked for.
>          '';
>        };

If we don't know any usecase for this setting then why do we have it at all? Just because it was always like does not mean we can't change it.
