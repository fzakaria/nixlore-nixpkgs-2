From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/roundcube: fix remote postgresql server
Date: Sun, 23 Apr 2023 11:50:55 +0000
Message-ID: <227782.rc1174565523@nixpkgs.nixlore.dev>
In-Reply-To: <227782.patch.9d5dba717041@nixpkgs.nixlore.dev>
References: <227782@nixpkgs.nixlore.dev> <227782.patch.9d5dba717041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227782#discussion_r1174565523
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -123,7 +123,15 @@ in
>      environment.etc."roundcube/config.inc.php".text = ''
>        <?php
> 
> -      ${lib.optionalString (!localDB) "$password = file_get_contents('${cfg.database.passwordFile}');"}
> +      ${lib.optionalString (!localDB) ''
> +        # Password file should be formated according to PostgreSQL .pgpass standard
> +        # see https://www.postgresql.org/docs/current/libpq-pgpass.html

this comment should go in the description of the option.
