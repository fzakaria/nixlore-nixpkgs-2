From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated haskell packages include incorrect dependencies
Date: Fri, 19 Aug 2022 11:48:32 +0000
Message-ID: <187430.c1220582165@nixpkgs.nixlore.dev>
In-Reply-To: <187430@nixpkgs.nixlore.dev>
References: <187430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187430#issuecomment-1220582165
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MangoIV The `_X_Y_Z` Haskell packages in Nixpkgs are somewhat of an implementation detail. We don't give any guarantees that they will work.  Although end users are free to use them, we accept PRs fixing packages that don't work, and we occasionally put them to good use in Nixpkgs.  These packages often don't get marked `broken` appropriately.

That said, it would of course be best if all the Haskell packages provided by Nixpkgs work.  The problem is that it is difficult to come up with some sort of system for Haskell packages in Nixpkgs that "just works" in all situations.  If you're not careful, it is very easy to come up with "diamond-dependency" situations.  The current Haskell package set in Nixpkgs, cabal2nix, and hackage2nix work together to mostly avoid diamond-dependencies.

------------------------------------

> It would be nice if anybody here could give me a hint at correct maintainers; perhaps cabal2nix maintainers?

There is the @NixOS/haskell team.
