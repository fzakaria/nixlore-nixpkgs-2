From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] paperless-ngx: init at 1.6.0, update NixOS service
Date: Tue, 12 Apr 2022 13:31:34 +0000
Message-ID: <168288.rc848441125@nixpkgs.nixlore.dev>
In-Reply-To: <168288.patch.0977227b8622@nixpkgs.nixlore.dev>
References: <168288@nixpkgs.nixlore.dev> <168288.patch.0977227b8622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168288#discussion_r848441125
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -2,11 +2,15 @@
> [...]
>  
>    defaultUser = "paperless";
>  
> +  hasOldSystemState = versionOlder config.system.stateVersion "22.05";
> +
>    hasCustomRedis = hasAttr "PAPERLESS_REDIS" cfg.extraConfig;
> +  redisServerName = if hasOldSystemState then "paperless-ng" else "paperless";
> +  redisServer = config.services.redis.servers.${redisServerName};

Does redis hold persistent data? I wonder if we really need that migration.
