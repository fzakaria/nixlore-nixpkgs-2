From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add option and change access to directories
Date: Wed, 31 Mar 2021 12:36:23 +0000
Message-ID: <117456.rc604857549@nixpkgs.nixlore.dev>
In-Reply-To: <117456.rc604811782@nixpkgs.nixlore.dev>
References: <117456@nixpkgs.nixlore.dev> <117456.rc604811782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117456#discussion_r604857549
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -277,11 +283,18 @@ in
> [...]
>          User = "redis";
>          Group = "redis";
> +        # Runtime directory and mode
> +        RuntimeDirectory = "redis";
> +        RuntimeDirectoryMode = "0750";
> +        # State directory and mode
> +        StateDirectory = "redis";
> +        StateDirectoryMode = "0750";

Need to simple configure service `mastodon` and other services that can use the unix socket:
```
      (lib.mkIf cfg.redis.enableUnixSocket {
        unixSocket = "/run/redis/redis.sock";
        unixSocketPerm = 770;
      })
```
