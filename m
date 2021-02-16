From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 12:15:18 +0000
Message-ID: <113244.rc576778359@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc576571472@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc576571472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576778359
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +    # PostgreSQL server
> +    services.postgresql.enable = true;
> +    # Mail server
> +    services.postfix.enable = mkOverride 999 true;
> +    # Cron daemon
> +    services.cron.enable = mkOverride 999 true;
> +    # Redis server
> +    services.redis = {

It should be a conditional right?
somethink like `if config.services.redis.enable then config.service.redis else { ... }`
