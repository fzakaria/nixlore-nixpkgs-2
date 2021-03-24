From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Wed, 24 Mar 2021 23:37:37 +0000
Message-ID: <117501.rc600943628@nixpkgs.nixlore.dev>
In-Reply-To: <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r600943628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -531,9 +549,15 @@ in {
> [...]
> -    };
> +    services.redis = lib.mkMerge [
> +      (lib.mkIf (cfg.redis.createLocally && cfg.redis.host == "127.0.0.1") {
> +        enable = true;
> +      })
> +      (lib.mkIf cfg.redis.enableUnixSocket {
> +        unixSocket = "/run/redis/redis.sock";
> +        unixSocketPerm = 770;

this options does not really exist according to the CI.
```
The option `services.redis.unixSocketPerm' does not exist. Definition values:
```

This can only be set via https://search.nixos.org/options?channel=unstable&show=services.redis.settings&from=0&size=50&sort=relevance&query=services.redis.
