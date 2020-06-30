From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is there random_1_2_0 in hackage-packages.nix?
Date: Tue, 30 Jun 2020 12:57:17 +0000
Message-ID: <91733.c651773274@nixpkgs.nixlore.dev>
In-Reply-To: <91733@nixpkgs.nixlore.dev>
References: <91733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91733#issuecomment-651773274
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann thanks - so how do I tell nix I want to use `random_1_2_0` without getting into to some sort of dependency hell?

If I try
```
let
  myHaskellPackageOverlay = self: super: {
    myHaskellPackages = super.haskellPackages.override {
    overrides = hself: hsuper: rec {
    random-fu     = super.haskell.lib.disableLibraryProfiling (hself.callPackage  ./random-fu { });
    random-source = super.haskell.lib.disableLibraryProfiling (hself.callPackage ./random-source { random = myRandom; });
    rvar          = super.haskell.lib.disableLibraryProfiling (hself.callPackage ./rvar { });

    myRandom =
      let newRandomSrc = builtins.fetchTarball {
        url = "https://hackage.haskell.org/package/random-1.2.0/random-1.2.0.tar.gz";
        sha256 = "06s3mmqbsfwv09j2s45qnd66nrxfp9280gnl9ng8yh128pfr7bjh";
      };
    in
      super.haskell.lib.dontCheck (
        hself.callCabal2nix "random" newRandomSrc {
        }
      );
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
then I get
```
Setup: Encountered missing or private dependencies:
splitmix ==0.1.*

builder for '/nix/store/wwi71jianla2znbgb0pn2ph3dm6ib35l-random-1.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/k0b5lysfqiqdpwsmmr0684jkl6skx8gk-random-source-0.3.0.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zlzw0nmfzq3h9k5dzb5k9b09c0vczg6d-speed-tests-0.0.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zlzw0nmfzq3h9k5dzb5k9b09c0vczg6d-speed-tests-0.0.0.1.drv' failed
```
Ok so I can get the version of `splitmix` I need
```
let
  myHaskellPackageOverlay = self: super: {
    myHaskellPackages = super.haskellPackages.override {
    overrides = hself: hsuper: rec {
    random-fu     = super.haskell.lib.disableLibraryProfiling (hself.callPackage  ./random-fu { }); # { random-shuffle = myRandomShuffle; });
    random-source = super.haskell.lib.disableLibraryProfiling (hself.callPackage ./random-source { random = myRandom; }); # { random = myRandom; mersenne-random-pure64 = myMersenne; });
    rvar          = super.haskell.lib.disableLibraryProfiling (hself.callPackage ./rvar { });

    myRandom =
      let newRandomSrc = builtins.fetchTarball {
        url = "https://hackage.haskell.org/package/random-1.2.0/random-1.2.0.tar.gz";
        sha256 = "06s3mmqbsfwv09j2s45qnd66nrxfp9280gnl9ng8yh128pfr7bjh";
      };
    in
      super.haskell.lib.dontCheck (
        hself.callCabal2nix "random" newRandomSrc {
          splitmix = mySplitMix;
        }
      );

      mySplitMix =
        let newSplitMixSrc = builtins.fetchTarball {
          url = "https://hackage.haskell.org/package/splitmix-0.1/splitmix-0.1.tar.gz";
          sha256 = "1k7l07h2w4fhjdqiqvw48if0irx0ngv6niach265j7lbfxsm8qql";
        };
      in
        super.haskell.lib.dontCheck (hself.callCabal2nix "splitmix" newSplitMixSrc {});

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
But now I get
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package mersenne-random-pure64 (mersenne-random-pure64-0.2.2.0-2yA9x39Gwr68e1qwz3kOtN) requires random-1.1-CUqV1zxrwrE4K5XCdTZSYy
      package random-source (random-source-0.3.0.9) requires random-1.2.0-5ahspqQGuId4hDT8TJF2rs

*** abort because of serious configure-time warning from Cabal
```
Ok we can add in `mersenne-random-pure64`
```
let
  myHaskellPackageOverlay = self: super: {
    myHaskellPackages = super.haskellPackages.override {
    overrides = hself: hsuper: rec {
    random-fu     = super.haskell.lib.disableLibraryProfiling (hself.callPackage  ./random-fu { }); # { random-shuffle = myRandomShuffle; });
    random-source = super.haskell.lib.disableLibraryProfiling (hself.callPackage ./random-source { random = myRandom; mersenne-random-pure64 = myMersenne; });
    rvar          = super.haskell.lib.disableLibraryProfiling (hself.callPackage ./rvar { });

    myRandom =
      let newRandomSrc = builtins.fetchTarball {
        url = "https://hackage.haskell.org/package/random-1.2.0/random-1.2.0.tar.gz";
        sha256 = "06s3mmqbsfwv09j2s45qnd66nrxfp9280gnl9ng8yh128pfr7bjh";
      };
    in
      super.haskell.lib.dontCheck (
        hself.callCabal2nix "random" newRandomSrc {
          splitmix = mySplitMix;
        }
      );

      mySplitMix =
        let newSplitMixSrc = builtins.fetchTarball {
          url = "https://hackage.haskell.org/package/splitmix-0.1/splitmix-0.1.tar.gz";
          sha256 = "1k7l07h2w4fhjdqiqvw48if0irx0ngv6niach265j7lbfxsm8qql";
        };
      in
        super.haskell.lib.dontCheck (hself.callCabal2nix "splitmix" newSplitMixSrc {});

      myMersenne =
        let newMersenneSrc = builtins.fetchTarball {
          url = "https://hackage.haskell.org/package/mersenne-random-pure64-0.2.2.0/mersenne-random-pure64-0.2.2.0.tar.gz";
          sha256 = "12r0wp35lmxn3k17pz7jjpljcskhj3yfkf8zd6vkx81fg1k2lfhk";
        };
      in
        super.haskell.lib.dontCheck (hself.callCabal2nix "mersenne-random-pure64" newMersenneSrc {random = myRandom; });
    };
  };
};

  nixpkgs = import <nixpkgs> { overlays = [ myHaskellPackageOverlay ]; };

in

nixpkgs.myHaskellPackages.callPackage ./tests/speed {
  random-source = nixpkgs.myHaskellPackages.random-source;
  random-fu     = nixpkgs.myHaskellPackages.random-fu;
  mersenne-random-pure64 = nixpkgs.myHaskellPackages.myMersenne;
}
```
But now I get
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package random-shuffle (random-shuffle-0.0.4-DNqQdCUiiVF3hilxbMkny0) requires random-1.1-CUqV1zxrwrE4K5XCdTZSYy
      package MonadRandom (MonadRandom-0.5.1.2-CJYGjs2grhnIGVYLkfUk5Q) requires random-1.1-CUqV1zxrwrE4K5XCdTZSYy
      package random-source (random-source-0.3.0.9-JAqrGdQo2pwIR9RGPY6gv1) requires random-1.2.0-5ahspqQGuId4hDT8TJF2rs
      package random-fu (random-fu-0.2.7.5) requires random-1.2.0-5ahspqQGuId4hDT8TJF2rs
      package mersenne-random-pure64 (mersenne-random-pure64-0.2.2.0-LEmFT5aHB7I6zXNuf7qrHL) requires random-1.2.0-5ahspqQGuId4hDT8TJF2rs
```
I can keep going but I am not sure when this will end.
