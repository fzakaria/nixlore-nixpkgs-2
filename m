From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Wed, 18 Nov 2020 04:24:57 +0000
Message-ID: <103183.c729396980@nixpkgs.nixlore.dev>
In-Reply-To: <103183@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#issuecomment-729396980
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR message specifically says that this "allows one to cross compile statically linked Haskell programs for armv7". This PR includes patches for `8.6.5-binary.nix`. However, when building ghc884, it looks like `ghc8102BinaryMinimal` is used if `isArch64`.
> 
> When _cross compiling_ for armv7, I'm guessing that `ghc865Binary` is used instead of `ghc8102BinaryMinimal`?

Yes, because `armv7l` is a 32 bit arm platform :D

> Also, you may be aware that `haskell-updates` has moved to track stackage nightly (#103740), which means that the Haskell package set will be built with ghc8102 (although this shouldn't directly affect anything, since `ghc8102` has the same logic around it's `bootPkgs` Haskell compiler). However, when stackage moves to ghc9, it looks like `bootPkgs` switches to `ghc8102Binary`, so it might be possible that ghc8102Binary will need to be patched sooner rather than later.

I wonder if this is already fixed for 8102, it's using the deb10 distribution and linking against ncurses 6 already without replacing libtinfo.so, i.e. the equivalent patch as this one for 865 has already been applied.
