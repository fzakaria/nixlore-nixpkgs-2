From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add configuration for redis and limiter settings
Date: Thu, 29 Jun 2023 14:43:21 +0000
Message-ID: <240325.rc1246722292@nixpkgs.nixlore.dev>
In-Reply-To: <240325.patch.0aa5adef62d9@nixpkgs.nixlore.dev>
References: <240325@nixpkgs.nixlore.dev> <240325.patch.0aa5adef62d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240325#discussion_r1246722292
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -65,6 +67,12 @@ in
>          '';
>        };
>  
> +      redisCreateLocally = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Configure local Redis server for searx.";

Is this needed for the limiter only or is also used for other purposes? In any case try to explain when it's needed. Also explain that it's a searx-ng only feature.
