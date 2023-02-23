From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bintools: Add response file support to `ld-wrapper`
Date: Thu, 23 Feb 2023 17:43:23 +0000
Message-ID: <213831.c1442182931@nixpkgs.nixlore.dev>
In-Reply-To: <213831@nixpkgs.nixlore.dev>
References: <213831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213831#issuecomment-1442182931
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I found the root cause of the failures, which I fixed in https://github.com/NixOS/nixpkgs/pull/213831/commits/1d9ab501771962cce3d466f1cd659180049e0469.  It turns out the failures were indicative of a real problem which is gone now.

I've also stress tested this on our internal Haskell codebase which has a large number of dependencies (both Haskell and non-Haskell dependencies) and is also itself a Haskell project with ~5000 modules (so, a lot to link in a single command, which is what motivated this fix in the first place).  I verified that with this change and https://gitlab.haskell.org/ghc/ghc/-/merge_requests/9897 we no longer hit the `ARG_MAX` linker limit due to consistent use of response files across the stack.

There was one failure that ofborg reported (on `x86_64-darwin`) that seems to just be a timeout, but the other platforms built fine, so I'm inclined to merge once the upstream PR against `cctools-port` (https://github.com/tpoechtrager/cctools-port/pull/132) is merged and then I'll adjust this PR to update the patch URL before merging.
