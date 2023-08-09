From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 11:37:27 +0000
Message-ID: <243619.c1671163470@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-1671163470
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to make it possible to use a non-threaded GHC to build GHC, but I'm not sure how. Should it be as above?

An extra flag in the arguments to the hadrian expression should be fine.

For the `dontCheck`s we can use the `bootstrapPackageSet` overlay in `haskell-packages.nix` would be best if those overrides are only applied if they need to be.

But agreed, let's do that in a separate PR!
