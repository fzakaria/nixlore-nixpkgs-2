From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Mon, 30 Jan 2023 15:07:16 +0000
Message-ID: <117501.rc1090747410@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc1089531954@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc1089531954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1090747410
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -292,14 +299,47 @@ in {
> [...]
> +          '';
>          };
>  
>          port = lib.mkOption {
>            description = lib.mdDoc "Redis port.";
> -          type = lib.types.port;
> -          default = 31637;
> +          type = lib.types.nullOr lib.types.port;

Fixed.
