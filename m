From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Thu, 23 Dec 2021 04:52:39 +0000
Message-ID: <146770.rc774315132@nixpkgs.nixlore.dev>
In-Reply-To: <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev> <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#discussion_r774315132
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -275,13 +276,12 @@ in package-set { inherit pkgs lib callPackage; } self // {
> [...]
> -        hoogle = callPackage ./hoogle.nix {
> -          inherit packages;
> -        };
> -      in withPackages (packages ++ [ hoogle ]);
> +    hoogleWithPackages = self.callPackage ./hoogle.nix {
> +      haskellPackages = self;
> +    };
> +    ghcWithHoogle = self.ghcWithPackages.override {

```suggestion

    # This is like a combination of ghcWithPackages and hoogleWithPackages.
    # It provides a derivation containing both GHC and Hoogle setup to see the given Haskell package database.
    #
    # Example:
    #   $ nix-shell -p 'haskellPackages.ghcWithHoogle (hpkgs: [ hpkgs.conduit hpkgs.lens ])'
    ghcWithHoogle = self.ghcWithPackages.override {
```
