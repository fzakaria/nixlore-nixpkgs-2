From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler: refactor LLVM handling, upgrade to latest LLVM version for each GHC version
Date: Tue, 23 Nov 2021 15:18:11 +0000
Message-ID: <146938.c976699594@nixpkgs.nixlore.dev>
In-Reply-To: <146938@nixpkgs.nixlore.dev>
References: <146938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146938#issuecomment-976699594
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, since I've discovered some issues with how we handle LLVM atm and it seems to require a set rebuild (currently still waiting on the current build finishing to start a new rotation), I'm gonna make this into a bigger PR that changes and refactors LLVM-related stuff for our GHCs, in particular:

* [x] Inherit `llvmPackages` from the `ghc` derivation in the package sets
* [x] Use LLVM 9 for GHC 9.0.1
* [x] Upgrade all other GHC LLVM versions to the latest supported (for e. g. `aarch64-darwin` support)
* [ ] Unify the use LLVM condition in the compiler expressions an `ghcWithPackages` (maybe in a follow up)
