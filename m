From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 22 Aug 2022 09:52:32 +0000
Message-ID: <168213.c1222120864@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1222120864
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using binaries from other distributions for bootstrapping purposes is acceptable and has precedent in nixpkgs (in the case of GNAT).

Usually we try to avoid bootstrapping *chains* to minimize the time we need to spend on bootstrapping a compiler on a stdenv rebuild, since their builds are bottlenecks by nature. However, in this case, I'd say it's up to you – we don't build powerpc64le on Hydra and don't have many support requirements for the platform. Packaging 8.6.* would allow us to build any GHC in nixpkgs after a long chain, whereas packaging 8.10.* would mean that it's much quicker to build the default GHC.

As a side note, you may want to consider making a separate GHC derivation for the debian ones, if there is not much code to be shared with the regular bindists from GHC HQ. I guess in the case of a debian binary, you wouldn't have a configure script etc.
