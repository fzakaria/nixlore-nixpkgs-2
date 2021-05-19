From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.packages: deal with evaluation fall out of most recent stackage update
Date: Wed, 19 May 2021 13:33:30 +0000
Message-ID: <123683.c844111132@nixpkgs.nixlore.dev>
In-Reply-To: <123683@nixpkgs.nixlore.dev>
References: <123683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123683#issuecomment-844111132
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like I had encountered these issues before. Can you tell how the loop got introduced?

As outlined in the commit message:

random 1.2.0 tests -> doctest -> syb tests -> tasty -> optparse-applicative tests -> QuickCheck -> random 1.2.0

We actually had that in `cabal-install` where we already used random 1.2.0 (see 5110223f4ae72b15d2a4ffa14ea1f1594b8a2351) and we used the `dontCheck` approach as well there.
