From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc94: package builds fail if Requires.private in required pc file are not available in the build environment
Date: Wed, 25 Jan 2023 14:55:11 +0000
Message-ID: <212192.c1403746230@nixpkgs.nixlore.dev>
In-Reply-To: <212192@nixpkgs.nixlore.dev>
References: <212192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212192#issuecomment-1403746230
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely due to https://github.com/haskell/cabal/issues/8455 or https://github.com/haskell/cabal/issues/8494.

Basically Cabal unnecessarily invokes `pkg-config` in a way that it looks into `Requires.private` which is only necessary for static linking. Under normal operation the libraries in there are not available in the build environment for purity reasons.

You can possibly work around this problem by overriding the Cabal version used for building `Setup.hs`.
