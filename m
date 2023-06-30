From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add configuration for redis and limiter settings
Date: Fri, 30 Jun 2023 20:24:08 +0000
Message-ID: <240325.rc1248258064@nixpkgs.nixlore.dev>
In-Reply-To: <240325.rc1245666003@nixpkgs.nixlore.dev>
References: <240325@nixpkgs.nixlore.dev> <240325.rc1245666003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240325#discussion_r1248258064
X-GitHub-Login: rnhmjoj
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

Yeah, searx development has kind of halted and broken engines are piling up.
