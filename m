From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Thu, 17 Nov 2022 16:29:58 +0000
Message-ID: <200724.rc1025422348@nixpkgs.nixlore.dev>
In-Reply-To: <200724.rc1025365849@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.rc1025365849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1025422348
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -168,6 +168,18 @@ in
> [...]
>              };
> +            ensureRoles = mkOption {
> +              type = types.listOf (types.enum [ "superuser" "create role" "create db" "replication" "bypass urls" ]);
> +              default = [ ];
> +              description = lib.mdDoc ''
> +                A list of roles to grant to the user. Under the hood this uses the
> +                [ALTER USER syntax](https://www.postgresql.org/docs/current/sql-alteruser.html) for each role in the list:
> +                `ALTER USER user.name WITH role`

Great suggestion. I will try to find some time this weekend to do this, as well as adding tests.
