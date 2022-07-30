From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 30 Jul 2022 17:39:32 +0000
Message-ID: <183717.rc933861580@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933448786@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933448786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933861580
X-GitHub-Login: SuperSandro2000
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

secrets like passwords should never be supplied via string because then they end up in plain text in the nix store which is world readable.
