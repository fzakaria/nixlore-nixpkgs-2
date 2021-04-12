From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Mon, 12 Apr 2021 02:06:13 +0000
Message-ID: <117501.rc611287290@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc600943628@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc600943628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r611287290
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

Still 
```
error: The option `services.redis.unixSocketPerm' does not exist. Definition values:
- In `/home/runner/work/nixpkgs/nixpkgs/nixos/modules/services/web-apps/mastodon.nix':
    {
      _type = "if";
      condition = false;
      content = {
        _type = "if";
    ...
(use '--show-trace' to show detailed location information)
Error: Process completed with exit code 1.
```
