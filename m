From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Netbox added keycloakClientSecret Option
Date: Sun, 20 Aug 2023 15:18:31 +0000
Message-ID: <250225.rc1299394297@nixpkgs.nixlore.dev>
In-Reply-To: <250225.patch.f50e8029cbaf@nixpkgs.nixlore.dev>
References: <250225@nixpkgs.nixlore.dev> <250225.patch.f50e8029cbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250225#discussion_r1299394297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -227,146 +236,151 @@ in {
>        extraConfig = ''
>          with open("${cfg.secretKeyFile}", "r") as file:
>              SECRET_KEY = file.readline()
> -      '';
> -    };
> +      '' + (if cfg.keycloakClientSecret != "" then ''

This could be simplified with lib.optionalString
