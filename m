From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 30 Jul 2022 19:38:53 +0000
Message-ID: <183717.rc933880938@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933448786@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933448786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933880938
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,485 @@
> [...]
> +            };
> +            userColumn = mkOption {
> +              type = types.str;
> +              example = "username";
> +              description = "The name of the column that contains a unix login name.";
> +            };
> +            passwordColumn = mkOption {
> +              type = types.str;

I try to explain it with an example:

Imagine that the setup is the following:

The authentication data is stored in a MySQL database on the host `mysql.example.com` in the database `auth`, which can be accessed by the MySQL-User `nixos_auth` and the MySQL-Password `example123`.

In the `auth` database is a table called `users` with the columns `id`, `username`, `hashedPassword` (there are still missing columns for `gids` and so for `libnss-mysql`, but this is just a minimal example for the `passwordColumn` of `pam_mysql`).

This would result in the following (incomplete) `users.mysql` configuration:

```nix
host = "mysql.example.com";
database = "auth";
user = "nixos_auth";
# /run/secrets/mysql-auth-pass contains "example123"
passwordFile = "/run/secrets/mysql-auth-pass";
pam.usernameColumn = "username";
pam.passwordColumn = "hashedPassword";
```

So `pam.passwordColumn` is literally just the column in the SQL table which contains the (hashed) passwords. A attacker can do nothing with just the column name, as long as he cannot connect to the database using the password from the password file `passwordFile`.

And if the attacker knows the password from password file, he can just run a `SELECT * FROM users` and then he has the complete content of the table. So he does not need the password column name at all.

So there is no reason to store the name of the `passwordColumn` in a file, because it is just the name of an SQL table column and nothing that is used to authenticate against something.
