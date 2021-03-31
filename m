From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add option and change access to directories
Date: Wed, 31 Mar 2021 14:04:00 +0000
Message-ID: <117456.rc604927277@nixpkgs.nixlore.dev>
In-Reply-To: <117456.rc604813710@nixpkgs.nixlore.dev>
References: <117456@nixpkgs.nixlore.dev> <117456.rc604813710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117456#discussion_r604927277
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

The `dir` parameter cannot be changed.
With:
```
services.redis.settings = { dir = "/var/lib/redis-example"; };
```
Error:
```
building all machine configurations...
error: The option `services.redis.settings.dir' has conflicting definition values:
- In `/home/.../mastodon.nix': "/var/lib/redis-example"
- In `/home/.../nixos/modules/services/databases/redis.nix': "/var/lib/redis"

```
