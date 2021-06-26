From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 10:29:50 +0000
Message-ID: <126531.rc659150940@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc651368357@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc651368357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659150940
X-GitHub-Login: leona-ya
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

I have a problem with that. I don't have much experience with mariadb. I could try to build something that sets the database charsets and collations correctly, but I won't be sure it's correct. Only postgresql I am sure about. What do you think: should I try or should I leave the creation of the database (maybe only when the user chooses mariadb) to the user?
