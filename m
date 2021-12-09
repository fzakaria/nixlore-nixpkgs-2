From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable multiple instances of redis-server
Date: Thu, 09 Dec 2021 14:00:35 +0000
Message-ID: <142635.rc765815242@nixpkgs.nixlore.dev>
In-Reply-To: <142635.rc765779884@nixpkgs.nixlore.dev>
References: <142635@nixpkgs.nixlore.dev> <142635.rc765779884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142635#discussion_r765815242
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -25,202 +26,261 @@ in {
> [...]
> -        type = types.int;
> -        default = 750;
> -        description = "Change permissions for the socket";
> -        example = 700;
> -      };
> +            bind = mkOption {
> +              type = with types; nullOr str;
> +              default = if name == "" then "127.0.0.1" else null;

For backward compatibility: previously `redis` was accessible over TCP by default, but this is not (easily) possible with multiple instances due to the need to allocate a TCP port.
