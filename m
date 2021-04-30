From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Fri, 30 Apr 2021 15:03:01 +0000
Message-ID: <117501.rc623948973@nixpkgs.nixlore.dev>
In-Reply-To: <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r623948973
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -28,7 +28,9 @@ let
>  
>      TRUSTED_PROXY_IP = cfg.trustedProxy;
>    }
> -  // (if cfg.smtp.authenticate then { SMTP_LOGIN  = cfg.smtp.user; } else {})
> +  // (if cfg.redis.enableUnixSocket then { REDIS_URL = "unix:///run/redis/redis.sock"; } else {})

```suggestion
  // (if cfg.redis.enableUnixSocket then { REDIS_URL = "unix://${config.services.redis.unixSocket}"; } else {})
```
with an additional assertion that `config.services.redis.unixSocket != null`
