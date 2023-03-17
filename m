From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: 1.3.1 -> 1.3.3
Date: Fri, 17 Mar 2023 17:12:04 +0000
Message-ID: <221688.rc1140498160@nixpkgs.nixlore.dev>
In-Reply-To: <221688.patch.d99eb5e079fb@nixpkgs.nixlore.dev>
References: <221688@nixpkgs.nixlore.dev> <221688.patch.d99eb5e079fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221688#discussion_r1140498160
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19371,7 +19371,7 @@ with pkgs;
>    c-blosc = callPackage ../development/libraries/c-blosc { };
>  
>    # justStaticExecutables is needed due to https://github.com/NixOS/nix/issues/2990
> -  cachix = (haskell.lib.compose.justStaticExecutables haskellPackages.cachix).overrideAttrs(o: {
> +  cachix = (haskell.lib.compose.justStaticExecutables haskell.packages.ghc944.cachix).overrideAttrs(o: {

```suggestion
  cachix = (haskell.lib.compose.justStaticExecutables haskell.packages.ghc94.cachix).overrideAttrs(o: {
```
