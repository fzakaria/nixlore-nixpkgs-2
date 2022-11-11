From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Fri, 11 Nov 2022 17:12:59 +0000
Message-ID: <200724.rc1020411978@nixpkgs.nixlore.dev>
In-Reply-To: <200724.rc1020406416@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.rc1020406416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1020411978
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -168,6 +168,18 @@ in
>                  }
>                '';
>              };
> +            ensureRoles = mkOption {
> +              type = types.listOf (types.enum [ "superuser" "create role" "create db" "replication" "bypass urls" ]);
> +              default = [ ];
> +              description = ''

Oh, thanks for the suggestion! I am happy to convert the rest of the descriptions to `mdDoc` as well, but didn't want to add too much noise to this pr.
