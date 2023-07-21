From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 18:32:12 +0000
Message-ID: <237838.rc1270972110@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1270937400@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1270937400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270972110
X-GitHub-Login: RaitoBezarius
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

I feel like it's fine because otherwise it would defeat the magical auto migration mechanism.
