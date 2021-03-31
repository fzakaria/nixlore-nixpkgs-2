From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add option and change access to directories
Date: Wed, 31 Mar 2021 11:27:31 +0000
Message-ID: <117456.rc604814428@nixpkgs.nixlore.dev>
In-Reply-To: <117456.patch.9d4aaf236627@nixpkgs.nixlore.dev>
References: <117456@nixpkgs.nixlore.dev> <117456.patch.9d4aaf236627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117456#discussion_r604814428
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -88,6 +88,13 @@ in
>          example = "/run/redis/redis.sock";
>        };
>  
> +      unixSocketPerm = mkOption {

Personally I would just recommend users to use `services.redis.settings.unixsocketperm = 750;` but this is fine :+1: It matches the `unixSocket` option nicely.
