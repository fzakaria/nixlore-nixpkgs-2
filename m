From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: Escape initial admin password and database password properly
Date: Thu, 03 Nov 2022 13:19:20 +0000
Message-ID: <198820.rc1012889267@nixpkgs.nixlore.dev>
In-Reply-To: <198820.rc1012142599@nixpkgs.nixlore.dev>
References: <198820@nixpkgs.nixlore.dev> <198820.rc1012142599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198820#discussion_r1012889267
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

Okay, I've added links in the comments to the relevant pages and also an assertion that `standard_conforming_strings` are not disabled.

I also found out that MySQL allows escape sequences by default and that has to be turned off temporarily for the expected behavior. And, when testing for that, I found that escape sequences are also interpreted somewhere in Keycloak or, more likely, the JDBC driver and have to be escaped in the config file.. *sigh*

@red-hood No problem! Thank you for raising the issue! :)
