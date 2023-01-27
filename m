From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Fri, 27 Jan 2023 23:06:03 +0000
Message-ID: <117501.rc1089531954@nixpkgs.nixlore.dev>
In-Reply-To: <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1089531954
X-GitHub-Login: SuperSandro2000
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

Could we just ignore the setting when the unix socket is used? This would make this a little less complex. Same for host.
