From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Wed, 11 Jan 2023 12:48:48 +0000
Message-ID: <117501.rc1066952328@nixpkgs.nixlore.dev>
In-Reply-To: <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1066952328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -718,11 +776,14 @@ in {
> [...]
> -      enable = true;
> -      port = cfg.redis.port;
> -      bind = "127.0.0.1";
> -    };
> +    services.redis.servers.mastodon = lib.mkIf redisActuallyCreateLocally (lib.mkMerge [
> +      ({
> +        enable = true;
> +      })

```suggestion
      {
        enable = true;
      }
```
