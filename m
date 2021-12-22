From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Wed, 22 Dec 2021 05:40:59 +0000
Message-ID: <146770.rc773613301@nixpkgs.nixlore.dev>
In-Reply-To: <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev> <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#discussion_r773613301
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -275,13 +276,12 @@ in package-set { inherit pkgs lib callPackage; } self // {
>      # To reload the Hoogle server automatically on .cabal file changes try

```suggestion
    # Example usage:
    #  $ nix-shell -p 'haskellPackages.hoogleWithPackages (p: [ p.mtl p.lens ])'
    #
    # To reload the Hoogle server automatically on .cabal file changes try
```

I think it would be nice to have a little comment here so someone reading through this would have an idea of how `hoogleWithPackages` it could be used.
