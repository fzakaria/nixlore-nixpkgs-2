From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc94x: apply the Cabal cycle patch on aarch64-darwin
Date: Wed, 09 Aug 2023 13:01:09 +0000
Message-ID: <247723.c1671285403@nixpkgs.nixlore.dev>
In-Reply-To: <247723@nixpkgs.nixlore.dev>
References: <247723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247723#issuecomment-1671285403
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann: I find this very surprising. I checked the release branches for GHC [9.4.1](https://gitlab.haskell.org/ghc/ghc/-/tree/ghc-9.4.1-release/libraries) to [9.4.5](https://gitlab.haskell.org/ghc/ghc/-/tree/ghc-9.4.5-release/libraries) and they all reference the same Cabal commit (the 3.8.1.0 release) via submodule.

I downloaded the source tarballs that nixpkgs references, but `git diff --no-index` seems to think that the Cabal packages are identical from v9.4.2 to v9.4.5.

So… I tried applying the patch, and I get that error on all versions. I don't know why it magically works for GHC 9.4.4 and 9.4.5 in the derivation.

I think I will need to recreate the patch for Cabal 3.8 properly, and open a new PR.
