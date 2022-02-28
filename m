From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Mon, 28 Feb 2022 02:46:40 +0000
Message-ID: <160733.c1053820080@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1053820080
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: Via Stackage Nightly 2022-02-27 cabal-install got downgraded from 3.6 to 3.4. We'll probably want to revert this? Thoughts?

> Stackage has re-added cabal-install recently which caused cabal-install to get downgraded to 3.4 to match the Cabal version shipped by GHC 9.0.2.

@sternenseemann 

I'm not super familiar with the interaction between GHC, `Cabal`, and `cabal-install`, but it sounds like later versions of `cabal-install` are backwards compatible with earlier `Cabal` and GHC versions?

So there shouldn't be any problem with `cabal-install-3.6.2.0` built with GHC-9.0.2 (which has `Cabal-3.4.1.0`).

If that is the case, then this sounds completely fine.  It actually sounds like the case could be made that Stackage Nightly should just upgrade to `cabal-install-3.6.2.0`
