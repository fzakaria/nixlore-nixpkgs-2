From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 14 Jul 2023 23:46:56 +0000
Message-ID: <237838.rc1264248106@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1264248106
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -36,6 +43,103 @@ let
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs."postgresql_${defaultPackageVersion}";
> +        defaultText = literalExpression ''pkgs.postgresql_${defaultPackageVersion}'';
> +        description = lib.mdDoc "Package to upgrade from";
> +      };
> +
> +      flags = mkOption {

I know that `settings` is the preferred name. Should I change it?
