From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 11 Apr 2022 17:41:38 +0000
Message-ID: <168213.c1095344194@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1095344194
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll convert this to a draft until #168199 is merged after which this will become useful.

Sigh.  I would appreciate it if you would give an approval-review to that PR then, or at least poke the people who are in a position to merge it.

One of the most dissatisfying parts of my experience with the mips64 support was everybody kind of dodging merges/reviews by making PR X a draft until PR Y merged.  This is especially frustrating since *github refuses to implement any form of bug dependencies*, something bugzilla has been able to do for decades...

In the mips64 case, the uber-blocker PR is this one: https://github.com/NixOS/nixpkgs/pull/166879.  If you can prod people into taking that seriously you'll be my personal hero.  A ton of packages vendored an impurity from libtool, and waiting for all of those packages to re-run autoconf is going take several years.  Due to dumb luck the "popular platforms" don't hit the impurity, so it's hard to get people to take the problem seriously since "works for me on x86".  The fix is small, simple, and confined to the affected platforms, but it's also not pretty (`substituteInPlace`) because the vendoring it compensates for is not pretty.

> Are there plans for CI / testing / Hydra jobset already?

Western Semiconductor offered to donate about $1,000 worth of mips64 hardware to nixorg with no strings attached.  @GrahamC mediated discussions with the nixorg board (or whatever it is called), who initially agreed to accept the donation.  I asked for a shipping address and then things sort of went to radio silence.

Anyways I am open to possibly doing something similar for power64le, but since the hardware is about 12 times as expensive (and about 100 times higher-performance) it would be a longer process to get that approved and there would be additional conditions -- like agreeing to return the hardware if it isn't being used.
