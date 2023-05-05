From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Fri, 05 May 2023 22:37:35 +0000
Message-ID: <229159.rc1186540666@nixpkgs.nixlore.dev>
In-Reply-To: <229159.rc1186493052@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev> <229159.rc1186493052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#discussion_r1186540666
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -352,12 +351,15 @@ in {
> [...]
>        dbhost = mkOption {
>          type = types.nullOr types.str;
> -        default = "localhost";
> +        default =
> +          if pgsqlLocal then "/run/postgresql"
> +          else if mysqlLocal then "localhost:/run/mysqld/mysqld.sock"
> +          else "localhost";
> +        defaultText = "localhost";

Agreed. Although the description explains this behavior, it might be confusing to see the defaultText contradicting it.
