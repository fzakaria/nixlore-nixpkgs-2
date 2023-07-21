From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 21:26:50 +0000
Message-ID: <237838.rc1271122255@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1270937400@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1270937400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1271122255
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

> it would defeat the magical auto migration mechanism.

While this tooling is nice because it automates a lot (repetitive) stuff for you, but it should still be very obvious what's going on under the hood, so I guess I disagree I'm afraid.
