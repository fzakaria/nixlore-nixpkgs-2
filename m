From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Wed, 22 Dec 2021 05:37:32 +0000
Message-ID: <146770.rc773612191@nixpkgs.nixlore.dev>
In-Reply-To: <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev> <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#discussion_r773612191
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -87,8 +87,11 @@ let
> [...]
>        auto = builtins.intersectAttrs (lib.functionArgs drv) scope;
>  
> +      # Converts a returned function to a functor attribute set if necessary
> +      ensureAttrs = v: if builtins.isFunction v then { __functor = _: v; } else v;
> +
>        # this wraps the `drv` function to add a `overrideScope` function to the result.
> -      drvScope = allArgs: drv allArgs // {
> +      drvScope = allArgs: ensureAttrs (drv allArgs) // {

In what situation is it critical that `ensureAttrs` is used here?  (I'm mostly just curious...)
