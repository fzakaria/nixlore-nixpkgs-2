From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 30 Jul 2022 18:31:33 +0000
Message-ID: <183717.rc933874948@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933448530@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933448530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933874948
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

The usecase for null is when the user selects another encryption method than 1/Y. For example when the user selects 2/mysql, this option will do nothing.

But a user can select 0/plain if the passwords in the database are unencrypted and I think we should let this option available if for some reasons a old SQL-Schema requires that.
