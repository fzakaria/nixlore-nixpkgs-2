From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 19:46:48 +0000
Message-ID: <119110.rc611237079@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611190378@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611190378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611237079
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,357 @@
> [...]
> +  # We only want to create a redis and database if we're actually going to connect to it.
> +  redisActuallyCreateLocally = cfg.redis.createLocally && cfg.redis.host == "127.0.0.1";
> +  databaseActuallyCreateLocally = cfg.database.createLocally && cfg.database.host == "/run/postgresql";
> +
> +  settingsFormat = pkgs.formats.yaml {};
> +  configFile = pkgs.writeText  "production.yaml" ''
> +    listen:
> +      port: ${toString cfg.listenHttp}

Do you need any help with this? Using `settings` instead of `extraConfig` would be nice.
