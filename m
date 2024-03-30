From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow callCabal2nix callers to tweak its source filtering
Date: Sat, 30 Mar 2024 20:21:50 +0000
Message-ID: <257730.rc1545491792@nixpkgs.nixlore.dev>
In-Reply-To: <257730.patch.99a617bfe13e@nixpkgs.nixlore.dev>
References: <257730@nixpkgs.nixlore.dev> <257730.patch.99a617bfe13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257730#discussion_r1545491792
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -207,16 +207,21 @@ in package-set { inherit pkgs lib callPackage; } self // {
> [...]
> -    callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
> +    callCabal2nixWithOptions = name: src: opts: args:
>        let
> -        filter = path: type:
> +        checkOpts = x@{extraCabal2nixOptions ? "", srcModifier ? null}: { inherit extraCabal2nixOptions srcModifier; };
> +        checkedOpts = if builtins.isString opts then checkOpts { extraCabal2nixOptions = opts; } else checkOpts opts;
> +        extraCabal2nixOptions = checkedOpts.extraCabal2nixOptions;
> +        srcModifier = checkedOpts.srcModifier;

I feel like this whole section could be simplified by e.g. using `or` or `inherit` syntax.
