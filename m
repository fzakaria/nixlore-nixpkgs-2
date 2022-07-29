From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Fri, 29 Jul 2022 16:47:56 +0000
Message-ID: <183717.rc933452112@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933448530@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933448530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933452112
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

As said in the description, this is only applied when `passwordCrypt`is set to 1 or `Y`. So the `null` does not disable the encryption.
