From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Wed, 18 Jan 2023 01:08:19 +0000
Message-ID: <184041.r1251749334@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#pullrequestreview-1251749334
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've not looked it over completely yet. I think the approach can be improved: Instead of changing the generated Z module, we should instead patch the [zinza template file](https://github.com/haskell/cabal/blob/master/templates/Paths_pkg.template.hs) (`libraries/Cabal/templates/Paths_pkg.template.hs`).

We can of course (due to bootstrapping problems) not easily run `zinza` in the build, but having both the patched template and the re-generated files in the patch make reviewing and maintaining it easier. We can even have a test that verifies consistency after the fact.

For a quick fix, I'd suggest forcing `enableSeparateBinOutput` to `false` for `aarch64-darwin` for now.

As a side note, it is concerning that the cabal-paths patch proves to be so troublesome, I personally would have never expected that upstream would have such a need to tinker with the (completely stable) Paths module generation; so having to maintain this patch is an even bigger nuisance than expected…
