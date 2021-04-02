From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add option and change access to directories
Date: Fri, 02 Apr 2021 06:51:22 +0000
Message-ID: <117456.rc606099582@nixpkgs.nixlore.dev>
In-Reply-To: <117456.rc604813710@nixpkgs.nixlore.dev>
References: <117456@nixpkgs.nixlore.dev> <117456.rc604813710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117456#discussion_r606099582
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -277,11 +283,18 @@ in
> [...]
> -        StateDirectory = "redis";
>          Type = "notify";
> +        # User and group
>          User = "redis";
>          Group = "redis";
> +        # Runtime directory and mode
> +        RuntimeDirectory = "redis";
> +        RuntimeDirectoryMode = "0750";

With:
```
services.redis.settings = lib.mkForce { dir = "/var/lib/redis-example"; };
```
Is writted such a configuration file:
```
cat /run/redis/redis.conf
```
```
dir /var/lib/redis-example
```
Result - redis not working.
