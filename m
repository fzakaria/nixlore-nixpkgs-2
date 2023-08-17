From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Thu, 17 Aug 2023 04:04:10 +0000
Message-ID: <243619.r1581725478@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#pullrequestreview-1581725478
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs I have split this into 11 separate (hopefully atomic) commits.

Awesome!  Thanks, this is nice and clean.

Sorry it took me so long to get to this.  LGTM except:

1. I have not yet built this (will do that tonight).
2. The first commit, which runs `autoreconfHook` for some versions and patches `./configure` for others.  This creates a real footgun.  Let's run `autoreconfHook` everywhere and not patch `./configure`.
3. > Due to bugs in cc-wrapper and binutils-wrapper

   Details?  Bug report?  A long-form explanation of what has been accomplished and what does/doesn't work should go in the commit message for the last commit.

4. > cross-compiling GHC still doesn't produce binaries usable without emulation or further fixes, but this will at the very least allow users to port GHC to platforms that Nixpkgs doesn't support natively.

   I'm having trouble understanding this.  If the cross-built GHC doesn't work, how does it "allow users to port GHC to platforms that Nixpkgs doesn't support natively"?

5. > Is it possible to have Hydra cross-compile GHC for all platforms?

   Yes, but we should probably be respectful of the computing load.

   Please add an entry to `tests.cross.sanity` for a good `build=x86_64` example of a build that should succeed with this PR?  That will guard against anybody undoing all your hard work later on!
