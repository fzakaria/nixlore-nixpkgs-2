From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: disable optimizations
Date: Sat, 06 Jun 2020 03:02:32 +0000
Message-ID: <89489.c639965898@nixpkgs.nixlore.dev>
In-Reply-To: <89489@nixpkgs.nixlore.dev>
References: <89489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89489#issuecomment-639965898
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry these changes caused things to fail!

I think I don't yet follow what the errors were. Is there a place I can see what ofborg said about this version, or a way I can reproduce it locally?

It looks like with this PR, the PGO (worth a ~16% speedup in my measurements) is disabled for python3Minimal but still active for the other builds, and the linker optimization (worth ~6%) is reverted for all builds.

If `fetchpatch` and `fetchurl` aren't an option, I'd be happy to revive a version of the linker optimization that uses patches in the tree, like we do for a number of other patches. But it seems like at least `fetchurl` ought to be available, so I'm also interested in trying to resolve what goes wrong with it.
