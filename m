From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 14:20:15 +0000
Message-ID: <177272.rc945793671@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc904284324@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc904284324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945793671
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

You can omit the `getEnv` logic entirely afaic. If you do keep it, it's ok to document it only in the natural language `description`.
