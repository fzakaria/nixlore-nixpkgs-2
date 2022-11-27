From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Sun, 27 Nov 2022 12:01:28 +0000
Message-ID: <200724.rc1032918428@nixpkgs.nixlore.dev>
In-Reply-To: <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1032918428
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -168,6 +169,140 @@ in
> [...]
> +                      and should not be used carelessly; it is best to do most
> +                      of your work as a role that is not a superuser. To create
> +                      a new database superuser, use CREATE ROLE name SUPERUSER.
> +                      You must do this as a role that is already a superuser.
> +
> +                      More information on postgres roles can be found [here](https://www.postgresql.org/docs/current/role-attributes.html)
> +                    '';
> +                    default = null;

`null` was underdocumented. Could you do the following? And maybe create a let binding for it, so you don't have to copy paste.

```nix
                    defaultText = lib.literalMD ''
                      `null`: do not set. For newly created roles, use PostgreSQL's default. For existing roles, do not touch this clause.
                    '';
```
