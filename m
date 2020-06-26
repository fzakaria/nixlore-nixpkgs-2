From: "pepeiborra" <pepeiborra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: doHaddockInterfaces
Date: Fri, 26 Jun 2020 08:39:49 +0000
Message-ID: <91557.c650061387@nixpkgs.nixlore.dev>
In-Reply-To: <91557@nixpkgs.nixlore.dev>
References: <91557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91557#issuecomment-650061387
X-GitHub-Login: pepeiborra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pepeiborra Ah, so you're saying that anywhere we are _already_ building haddocks, then the addition in this PR shouldn't cause any new build failures?

Kind of, except that `cabal haddock` doesn't parse comments in exe/test/bench suites, but this change will. 

Unfortunately I believe there is no way to instruct Cabal to use a GHC option only in the library stanza. This has been raised in the Cabal issue tracker, but no mention of progress:

- https://github.com/haskell/cabal/issues/6825
