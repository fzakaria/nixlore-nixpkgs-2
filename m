From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Tue, 19 Jul 2022 08:02:56 +0000
Message-ID: <182023.c1188730697@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023#issuecomment-1188730697
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout The problem is more generally that the nix haskell builds don't actually use the cabal binary (which would be easy to override), but use Setup.hs files, that are compiled with a specific ghc version (separate from the main build) and it's own set of dependencies. It's much harder to just override those dependencies because they are all tangled up in the haskellPackage package-set.
That's why I went with the route of just fixing the paths to the (cabal-build)-ghc so I can use haskellPackages.ghc923 for the build tooling and haskellPackages.ghc844 for the actual compilation.

AFAIK This is supported just fine because the actual Haskell code that gets compiled only cares about it's compiler and not about the cabal version. Making the actual compiler changeable is why cabal provides the ```--with-compiler``` flag.

In any case, I'll provide a nix flake showing how this is used later today.

@cdepillabout could you maybe give me a hint on how to test this properly? I tested my flake with this and it rebuilt a whole lot of the haskellPackages and worked fine, but those are not proper tests.

Because this is essentially changing the build deps of all haskellPackages for all ghc versions, i'm having a hard time actually running nixpkgs-review on this because it takes >200GB to build and I don't have that much space on my build machine.
