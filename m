From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 13:16:54 +0000
Message-ID: <177272.rc945720227@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc904284324@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc904284324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945720227
X-GitHub-Login: piegamesde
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

Hm, the part with `builtins.getEnv` does not make me happy (independently of the usual purity concerns). Because I want to document that this is part of the function, but if I actually make it part of the function, one could accidentally override this behavior away, which is not desirable.
