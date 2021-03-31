From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add option and change access to directories
Date: Wed, 31 Mar 2021 13:01:13 +0000
Message-ID: <117456.rc604875720@nixpkgs.nixlore.dev>
In-Reply-To: <117456.rc604811964@nixpkgs.nixlore.dev>
References: <117456@nixpkgs.nixlore.dev> <117456.rc604811964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117456#discussion_r604875720
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -277,11 +283,18 @@ in
> [...]
> +        # Runtime directory and mode
> +        RuntimeDirectory = "redis";
> +        RuntimeDirectoryMode = "0750";
> +        # State directory and mode
> +        StateDirectory = "redis";
> +        StateDirectoryMode = "0750";
> +        # Access write directories
> +        UMask = "0027";

Need to enable access to `dump.rdb` file only redis group.
```
sudo ls -lah /var/lib/redis
итого 557K
drwxr-x---  2 redis redis    3 мар 31 15:37 .
drwxr-xr-x 15 root  root  4,0K мар 31 15:05 ..
-rw-r-----  1 redis redis 693K мар 31 15:37 dump.rdb

```
