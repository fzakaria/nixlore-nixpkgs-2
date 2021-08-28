From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overridden haskellPackages.callPackage passes a haskellPackages that doesn't contain the added packages
Date: Sat, 28 Aug 2021 14:47:59 +0000
Message-ID: <135046.c907636638@nixpkgs.nixlore.dev>
In-Reply-To: <135046@nixpkgs.nixlore.dev>
References: <135046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135046#issuecomment-907636638
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> callPackage will enforce a consistent scope already. Also you don't need to explicitly add ghc if you use the mkDerivation provided by haskellPackages.

Yeah, I think it will probably be better to rework my code to use `callPackage`. This code comes from a past where I was not aware of this function.

> Another thing is that it's not wise to assume that your haskell package set is called haskellPackages since that is just the default set (granted the one you're most likely to be using). Therefore I think it is probably not a good idea to add a workaround for your issue: It would be quite weird if `haskell.packages.ghc901.callPackages ({ haskellPackages }: haskellPackages)` did return `haskell.packages.ghc901` itself, as it isn't called that.

Hrm, maybe I am interpreting it wrong, but my understanding is rather that a function `{ haskellPackages } : ...` gets a set of haskell packages as input, all of them compatible with a given compiler version. Then `pkgs.haskellPackages`  is the default haskell package set, with the default compilation configuration, and `haskell.packages.ghc901` is another package set, containing the same packages, but compiled with another version of ghc.

In that sense the example you wrote does make sense to me. If you run `haskell.packages.ghc901.callPackages ({ haskellPackages })` I expect `haskellPackages` to bind to the `haskell.packages.ghc901` package set.

I understand that what I get in my example is really `pkgs.haskellPackages`, as I am inheriting from the top level `pkgs`, but I am also curious about where my interpretation breaks down. Just to get better understanding of the underlying design choices.

Thanks for the references and the explanations by the way, they have been very helpful.
