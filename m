From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Fri, 05 May 2023 20:53:39 +0000
Message-ID: <229159.rc1186493052@nixpkgs.nixlore.dev>
In-Reply-To: <229159.patch.fddf531c6fa3@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev> <229159.patch.fddf531c6fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#discussion_r1186493052
X-GitHub-Login: Ma27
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

I think it's a common practice to copy the expression from `default`, but use `defaultText = literalExpression ''<the expr>'';`. Right now it's kinda misleading because in a lot of cases the `default` from your manual will be different from the actual default.
