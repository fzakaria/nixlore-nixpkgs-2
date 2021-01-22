From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Fri, 22 Jan 2021 12:14:30 +0000
Message-ID: <109711.rc562591754@nixpkgs.nixlore.dev>
In-Reply-To: <109711.patch.951f41fd41bc@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.patch.951f41fd41bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r562591754
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,371 @@
> [...]
> +        APP_CONFIG_CACHE=${cfg.cacheDir}/config.php
> +        APP_ROUTES_CACHE=${cfg.cacheDir}/routes-v7.php
> +        APP_EVENTS_CACHE=${cfg.cacheDir}/events.php
> +        ${optionalString (cfg.nginx.addSSL || cfg.nginx.forceSSL || cfg.nginx.onlySSL || cfg.nginx.enableACME) "SESSION_SECURE_COOKIE=true"}
> +        ${toString cfg.extraConfig}
> +        " > "${cfg.dataDir}/.env"
> +        # set permissions
> +        chown ${user} "${cfg.dataDir}/.env"

The directory is already owned by this user, and the user has no permission to do this.
