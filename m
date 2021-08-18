From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Wed, 18 Aug 2021 22:26:17 +0000
Message-ID: <96910.rc691645943@nixpkgs.nixlore.dev>
In-Reply-To: <96910.patch.97ed2d3763c3@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev> <96910.patch.97ed2d3763c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#discussion_r691645943
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -483,7 +483,7 @@ in
>              ''
>                ( echo "CREATE USER IF NOT EXISTS '${user.name}'@'localhost' IDENTIFIED WITH ${if isMariaDB then "unix_socket" else "auth_socket"};"
>                  ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
> -                  echo "GRANT ${permission} ON ${database} TO '${user.name}'@'localhost';"
> +                  echo 'GRANT ${permission} ON ${database} TO `${user.name}`@`localhost`;'

I checked (code-wise) that this shouldn't break anything but somebody else should probably also check that. Also I would run some other modules that use this before merging.
