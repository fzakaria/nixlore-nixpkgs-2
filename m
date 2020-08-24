From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc865.base-noprelude is broken (breaks pandoc on ghc865)
Date: Mon, 24 Aug 2020 01:35:13 +0000
Message-ID: <95970.c678860220@nixpkgs.nixlore.dev>
In-Reply-To: <95970@nixpkgs.nixlore.dev>
References: <95970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95970#issuecomment-678860220
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Aaah, that makes sense.  Thanks for the clarification.

@lf- In that case, you should be aware that the support for various Haskell packages not on the current main Haskell compiler can be very spotty.

For instance, the current main Haskell compiler is GHC-8.8.  As @maralorn said, Pandoc is built with GHC-8.8, but it may not be working on GHC-8.10, GHC-8.6, etc.

If you'd like to build Pandoc with an older GHC, I suggest you just use an older version of Nixpkgs, where the main GHC is older.
