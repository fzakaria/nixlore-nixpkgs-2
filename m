From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Mon, 12 Apr 2021 12:01:09 +0000
Message-ID: <117501.rc611566709@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc600943628@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc600943628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r611566709
X-GitHub-Login: Izorkin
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

Fixed
