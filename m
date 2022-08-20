From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated haskell packages include incorrect dependencies
Date: Sat, 20 Aug 2022 09:53:37 +0000
Message-ID: <187430.c1221270089@nixpkgs.nixlore.dev>
In-Reply-To: <187430@nixpkgs.nixlore.dev>
References: <187430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187430#issuecomment-1221270089
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that it's a hard task to make a "just works solution", however in this case it looks like when generating the hackage nix expression it just doesn't put in the mangled version of the library but instead makes it depend on the non-mangled one which makes it really look like a bug instead of a missing feature.

I want to add here that really there is no such thing as a correct dependency in this case – the solution maybe looks obvious to humans. The packages are not actually linked, this is just a consequence of their constraints and constraint solving.

nixpkgs haskell package set, however, is built around the idea that we actually inherit one big constraint solving solution which has as many packages working as possible. That is Stackage and we try having as much packages not part of Stackage working as well on a best effort basis. The key then is that `cabal2nix` / `hackage2nix` actually need to have zero knowledge about hackage and available version: It can just mechanistically convert a cabal file to a Nix expression *without any constraint solving*. The solving is offloaded to the curation of the package set, so in the normal case the Nix expression can expect the input `singletons-th` to be the right version.

The underscored packages are there for convenience mostly, so we don't have to manually add some latest version and regenerate the package set if we want to add a hack for some leaf package where we can afford the inconsistency. It is also useful for downstream users of course and alternative package sets, e.g. you could just add the following lines to the 9.2 overlay:

```nix
{
  singletons-base = doDistribute self.singletons-base_3_1;
  singletons-th = doDistribute self.singletons-th_3_1;
}
```

The alternative package sets are really second class citizens in this regard, since they inherit the main package set's constraint solution / curation, which may not work due to the differing core libs / GHC version.

Doing constraint solving for the versioned attributes, however, would not be practical: You would soon run into extra inconsistencies, requiring us to add even more versioned attributes to the package set. This would probably not really stop anywhere, leading to us shipping basically half of hackage instead of just 1-2 versions of every package. That consequence would not be acceptable: The package set is arguably too big already (the Nix parser needs about a second to process `hackage-packages.nix`) and regenerating the package set would also get quite expensive, since we'd need to run the cabal solver for every versioned package at least.

In conclusion, I'd argue that this is neither a missing feature nor a bug, but rather a consequence of the design decisions taken for nixpkgs' haskell infrastructure: If you have a consistent, curated package set (and a inconsistent package repository), it simply won't be possible to get *any given version* of any given package to work.

A probably more meaningful way to combat the actual issue you are having, would be to generate independent package sets for each compiler version (e.g. a package set based on stackage nightly for GHC 9.2), but I don't think the benefits are really justifiable in light of the file sizes we'd need to check into the git repository and the limited maintainer time we have available.
