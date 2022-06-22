From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 22 Jun 2022 22:15:36 +0000
Message-ID: <177272.rc904284324@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r904284324
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -123,6 +123,32 @@ let
> [...]
> +      '';
> +    };
> +
> +    ignoreWarningsPredicate = mkOption {
> +      type = types.functionTo types.bool;
> +      default = null;
> +      # getEnv part is in check-meta.nix
> +      defaultText = literalExpression ''_: false || builtins.getEnv "NIXPKGS_IGNORE_WARNINGS" == "1"'';

By default it uses `ignoreWarningsPackages`.
It will be easy to keep in sync when you've moved the default implementation here.
