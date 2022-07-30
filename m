From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 30 Jul 2022 18:33:34 +0000
Message-ID: <183717.rc933875186@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933448786@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933448786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933875186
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

Again: that is not a password. It is just the name of the column in the users table of the database which _stores_ the passwords.

So the content of this option is just a column name and this is not critical in my opinion.
