From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 30 Jul 2022 19:54:48 +0000
Message-ID: <183717.rc933882296@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933448530@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933448530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933882296
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,485 @@
> [...]
> +
> +                8 (or "sha512")
> +
> +                9 (or "sha256")
> +              '';
> +            };
> +            cryptDefault = mkOption {
> +              type = types.nullOr (types.enum [ "md5" "sha256" "sha512" "blowfish" ]);

The hashing algorithm specified in `cryptDefault` is only used when `crypt` is set to `1` or `Y`. Because in this case, the passwords in the `passwordColumn` (again: this is just a column name) are hashed by the MySQL `CRYPT()` function, which needs the hashing algorithm as a parameter.

If the passwords are hashed for example by using the MySQL `PASSWORD()` function, then we would select `2` or `mysql` as the value for `crypt`.

In this case, hashing algorithm from `cryptDefault` is ignored by `pam_mysql`, because it only needs it when the passwords are hashed with the `CRYPT()` function which only happens when `crypt` is set to `1` or `Y`. So `cryptDefault` is nullable for when `crypt` is set to anything except `1` or `Y`.

So now to the plain passwords: plain passwords are possible in `pam_mysql` and they are used when `crypt` is set to `0` or `plain`.

As already said, I think we can still allow this setting, because maybe someone uses a veeery old SQL schema (for example from a proprietary software) which saves the password in plaintext. Additionally, there is the "HIGHLY DISCOURAGED" in the description of `crypt`.
