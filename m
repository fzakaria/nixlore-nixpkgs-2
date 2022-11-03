From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: add option withPostgres
Date: Thu, 03 Nov 2022 13:46:04 +0000
Message-ID: <196342.rc1012922293@nixpkgs.nixlore.dev>
In-Reply-To: <196342.r1166917520@nixpkgs.nixlore.dev>
References: <196342@nixpkgs.nixlore.dev> <196342.r1166917520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196342#discussion_r1012922293
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -6,7 +6,9 @@ let
>    cfg = config.services.etebase-server;
>  
>    pythonEnv = pkgs.python3.withPackages (ps: with ps;
> -    [ etebase-server daphne ]);
> +    [ etebase-server daphne ]
> +    ++ optional (cfg.settings.database.engine == "django.db.backends.postgresql") psycopg2
> +  );

I think we can remove this since `withPostgres`'s default is `true`.
But I guess we could also set `withPostgres` to `false` by default and keep this.
Would be nice to have a third opinion on this.
