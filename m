From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Fri, 07 Jan 2022 23:32:38 +0000
Message-ID: <146770.rc780585098@nixpkgs.nixlore.dev>
In-Reply-To: <146770.rc773612191@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev> <146770.rc773612191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#discussion_r780585098
X-GitHub-Login: sternenseemann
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

I'd rather say that this is a potential bug in top level `callPackage` or a pitfall — in principle the behavior of top level `callPackage` is the same: cnovert a function to a functor set in order to be able to add the `override` attribute. Haven't tried debugging this particular case though.
