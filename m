From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated haskell packages include incorrect dependencies
Date: Sat, 20 Aug 2022 14:55:43 +0000
Message-ID: <187430.c1221329434@nixpkgs.nixlore.dev>
In-Reply-To: <187430@nixpkgs.nixlore.dev>
References: <187430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187430#issuecomment-1221329434
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs haskell package set, however, is built around the idea that we actually inherit one big constraint solving solution which has as many packages working as possible. That is Stackage and we try having as much packages not part of Stackage working as well on a best effort basis. The key then is that cabal2nix / hackage2nix actually need to have zero knowledge about hackage and available version: It can just mechanistically convert a cabal file to a Nix expression without any constraint solving. The solving is offloaded to the curation of the package set, so in the normal case the Nix expression can expect the input singletons-th to be the right version.

This changes the situation completely, thank you for that clarification. 

> The alternative package sets are really second class citizens in this regard, since they inherit the main package set's constraint solution / curation, which may not work due to the differing core libs / GHC version.

this is a pity as some of the packages don't work with ghc > 8107 which is quite outdated at this point. (considering there's the fourth version of ghc92 and ghc941 out)

> A probably more meaningful way to combat the actual issue you are having, would be to generate independent package sets for each compiler version (e.g. a package set based on stackage nightly for GHC 9.2), but I don't think the benefits are really justifiable in light of the file sizes we'd need to check into the git repository and the limited maintainer time we have available.

maybe this is not necessary; it would already help to have the nix expression that generates the packageset; if you really want to depend on this, you can build it yourself? 

I don't see any reason why the nixpkgs hydra would have to build everything that can be theoretically distributed?
