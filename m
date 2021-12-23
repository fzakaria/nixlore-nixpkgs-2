From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Thu, 23 Dec 2021 04:50:13 +0000
Message-ID: <146770.rc774314568@nixpkgs.nixlore.dev>
In-Reply-To: <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev> <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#discussion_r774314568
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -266,7 +264,10 @@ in package-set { inherit pkgs lib callPackage; } self // {
>             then (modifier drv).envFunc {inherit withHoogle;}
>             else modifier drv;
>  
> -    ghcWithPackages = selectFrom: withPackages (selectFrom self);
> +    ghcWithPackages = self.callPackage ./with-packages-wrapper.nix {

```suggestion
    # This can be used to easily create a derivation containing GHC and the specified set of Haskell packages.
    #
    # Example:
    #   $ nix-shell -p 'haskellPackages.ghcWithPackages (hpkgs: [ hpkgs.mtl hpkgs.lens ])'
    #   $ ghci    # in the nix-shell
    #   Prelude > import Control.Lens
    #
    # GHC is setup with a package database with all the specified Haskell packages.
    #
    # ghcWithPackages :: (HaskellPkgSet -> [ HaskellPkg ]) -> Derivation
    ghcWithPackages = self.callPackage ./with-packages-wrapper.nix {
```

Just a little documentation.  Feel free to edit or change anything here.
