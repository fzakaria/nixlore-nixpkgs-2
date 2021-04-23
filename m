From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Fri, 23 Apr 2021 04:18:43 +0000
Message-ID: <120249.rc618927268@nixpkgs.nixlore.dev>
In-Reply-To: <120249.patch.ba354d5ad802@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.patch.ba354d5ad802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r618927268
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -76,6 +76,10 @@ rec {
>     */
>    dontHaddock = drv: overrideCabal drv (drv: { doHaddock = false; });
>  
> +  /* setBuildTarget let's you specify which parts of the package to build
> +   */
> +  setBuildTarget = buildTarget: drv: overrideCabal drv (drv: { inherit buildTarget; });

Two things here:

1. Could you add an example to this doc comment here showing what you might be able to set the `buildTarget` value to?  It would be nice if users could get an idea of what values they can set `buildTarget` to without having to look through the Cabal manual.
2. Could you add a test for `setBuildTarget`?  I'd like this just to make sure we don't accidentally break it at some point in the future.  You can add the test here: https://github.com/NixOS/nixpkgs/blob/afb7177ecada3a2ae341ed906656a0b3f8e9db0e/pkgs/test/default.nix.  Here's another Haskell test you could use as a base: https://github.com/NixOS/nixpkgs/blob/afb7177ecada3a2ae341ed906656a0b3f8e9db0e/pkgs/test/haskell-documentationTarball/default.nix.
