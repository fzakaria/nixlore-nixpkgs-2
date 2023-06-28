From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add configuration for redis and limiter settings
Date: Wed, 28 Jun 2023 19:22:43 +0000
Message-ID: <240325.rc1245666003@nixpkgs.nixlore.dev>
In-Reply-To: <240325.patch.0aa5adef62d9@nixpkgs.nixlore.dev>
References: <240325@nixpkgs.nixlore.dev> <240325.patch.0aa5adef62d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240325#discussion_r1245666003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -158,6 +191,17 @@ in
> [...]
> +      {
> +        assertion = cfg.redisCreateLocally -> (cfg.settings.redis.url == "redis://localhost:6379");
> +        message = "When services.searx.redisCreateLocally is enabled, you need to use redis://localhost:6379 as a cache server.";
> +      }
> +      {
> +        assertion = (cfg.limiterSettings != { }) -> cfg.package.pname == "searxng";
> +        message = "services.searx.limiterSettings requires services.searx.package to be searxng.";
> +      }

Maybe we can also switch the default at some point to searxng
