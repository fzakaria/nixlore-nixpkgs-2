From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Thu, 17 Nov 2022 15:44:49 +0000
Message-ID: <200724.rc1025365849@nixpkgs.nixlore.dev>
In-Reply-To: <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1025365849
X-GitHub-Login: roberth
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

Can clauses be removed? We don't seem to have enough knowledge to remove unmentioned roles.

The linked page lists negatives as well: `NOSUPERUSER`, etc. Could those be used for this purpose?
A better option representation would be `types.attrsOf types.bool`. (or even individual options, to restrict it to known-valid attribute names; not sure if that's better)

With this infrastructure in place, we can also provide an option (off by default, not to break configs) for fully declarative user permissions; a matter of conditionally assigning some `lib.mkDefault` defaults to those options, so that they cover all possible clauses.
