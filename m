From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is there random_1_2_0 in hackage-packages.nix?
Date: Tue, 30 Jun 2020 17:16:18 +0000
Message-ID: <91733.c651929984@nixpkgs.nixlore.dev>
In-Reply-To: <91733@nixpkgs.nixlore.dev>
References: <91733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91733#issuecomment-651929984
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm - I thought I had tried that but in any event this worked
```
let
  myHaskellPackageOverlay = self: super: {
    myHaskellPackages = super.haskellPackages.override {
    overrides = hself: hsuper: rec {
        random = hsuper.random_1_2_0;
        mkDerivation = args: hsuper.mkDerivation (args // {
          doCheck = false;
          doHaddock = false;
        });

    random-fu     = super.haskell.lib.disableLibraryProfiling (hself.callPackage  ./random-fu { });
    random-source = super.haskell.lib.disableLibraryProfiling (hself.callPackage ./random-source { random = hsuper.random_1_2_0; });
    rvar          = super.haskell.lib.disableLibraryProfiling (hself.callPackage ./rvar { });
    splitmix      = hsuper.splitmix_0_1;
    MonadRandom   = hsuper.MonadRandom_0_5_2;
    };
  };
};

  nixpkgs = import <nixpkgs> { overlays = [ myHaskellPackageOverlay ]; };

in

nixpkgs.myHaskellPackages.callPackage ./tests/speed {
  random-source = nixpkgs.myHaskellPackages.random-source;
  random-fu     = nixpkgs.myHaskellPackages.random-fu;
}
```
