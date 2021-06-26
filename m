From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 20:18:17 +0000
Message-ID: <126531.rc659219557@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc651368357@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc651368357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659219557
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +      ];
> +    };
> +
> +    services.mysql = optionalAttrs (useMysql && cfg.config.database.createDatabase) {
> +      enable = mkDefault true;
> +      package = mkDefault pkgs.mariadb;
> +
> +      ensureDatabases = [ cfg.config.database.database ];

That sounds good :+1:
