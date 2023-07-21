From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 17:53:49 +0000
Message-ID: <237838.rc1270937400@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270937400
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -36,6 +43,104 @@ let
> [...]
> +    };
> +
> +  upgradeOptions = upgrade: {
> +    options = {
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs."postgresql_${defaultPackageVersion}";
> +        defaultText = literalExpression ''pkgs.postgresql_${defaultPackageVersion}'';

Do we really want a defaul there? I'd prefer to force people to explicitly specify where to upgrade from (this is also good to make sure that people actually think about what they're about to do - especially when talking about a DB migration).

Also, it's kinda weird that `services.postgresql.package` and this option now point to the same package by default :sweat_smile:
