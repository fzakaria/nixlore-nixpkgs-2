From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: Escape initial admin password and database password properly
Date: Wed, 02 Nov 2022 22:03:04 +0000
Message-ID: <198820.rc1012335443@nixpkgs.nixlore.dev>
In-Reply-To: <198820.rc1012142599@nixpkgs.nixlore.dev>
References: <198820@nixpkgs.nixlore.dev> <198820.rc1012142599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198820#discussion_r1012335443
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -544,7 +544,12 @@ in
> [...]
>              trap 'rm -f "$create_role"' EXIT
> 
> +            # Read the password from the credentials directory and
> +            # escape any single quotes by adding additional single
> +            # quotes after them.
>              db_password="$(<"$CREDENTIALS_DIRECTORY/db_password")"
> +            db_password="''${db_password//\'/\'\'}"
> +

Ahh I see, didn't read that far, makes sense! Ideally we wouldn't have to do this escaping ourselves, but from some research it looks like there's no other way for postgresql. I think we should at least link to [postgresql's string escaping rules](https://www.postgresql.org/docs/current/sql-syntax-lexical.html#SQL-SYNTAX-CONSTANTS) though. Also check out that caution ssign there, it seems to imply that the string escaping can change depending on the [standard_conforming_strings](https://www.postgresql.org/docs/current/runtime-config-compatible.html#GUC-STANDARD-CONFORMING-STRINGS) parameter, whose default changed in the past.. This could mess the escaping here up :neutral_face:
