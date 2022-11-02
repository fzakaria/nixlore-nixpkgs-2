From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: Escape initial admin password and database password properly
Date: Wed, 02 Nov 2022 19:47:08 +0000
Message-ID: <198820.rc1012231657@nixpkgs.nixlore.dev>
In-Reply-To: <198820.rc1012142599@nixpkgs.nixlore.dev>
References: <198820@nixpkgs.nixlore.dev> <198820.rc1012142599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198820#discussion_r1012231657
X-GitHub-Login: talyz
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

It's to escape any single quotes in the password which would otherwise break the quoting of the password in the SQL snippet further down. Single quotes can be escaped in SQL by adding an additional single quote in front of them, so that's what this does.
