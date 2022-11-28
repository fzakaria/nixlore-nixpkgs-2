From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Mon, 28 Nov 2022 15:20:01 +0000
Message-ID: <200724.rc1033677148@nixpkgs.nixlore.dev>
In-Reply-To: <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1033677148
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -168,6 +169,154 @@ in
> [...]
> +                  superuser = true;
> +                  createrole = true;
> +                  createdb = true;
> +                }
> +              '';
> +              default = {};
> +              defaultText = lib.literalMD ''
> +                If not set then the user created will have the default permissions assigned by postgres

```suggestion
                The default, `null`, means that the user created will have the default permissions assigned by PostgreSQL. Subsequent server starts will not set or unset the clause, so imperative changes are preserved.
```
