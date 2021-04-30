From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Fri, 30 Apr 2021 16:58:53 +0000
Message-ID: <117501.rc624026650@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc623949331@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc623949331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r624026650
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -555,9 +573,15 @@ in {
> [...]
> -      enable = true;
> -    };
> +    services.redis = lib.mkIf (cfg.redis.createLocally && cfg.redis.host == "127.0.0.1") (lib.mkMerge [
> +      ({
> +        enable = true;
> +      })
> +      (lib.mkIf cfg.redis.enableUnixSocket {
> +        unixSocket = "/run/redis/redis.sock";

Error build configuration:
```
building all machine configurations...
error: infinite recursion encountered, at /home/user/works/src-nix/nixpkgs/lib/modules.nix:523:9
(use '--show-trace' to show detailed location information)

```
