From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.{or,four}molu: Disable `fixity-th` flag
Date: Fri, 18 Nov 2022 04:50:48 +0000
Message-ID: <201692.c1319539169@nixpkgs.nixlore.dev>
In-Reply-To: <201692@nixpkgs.nixlore.dev>
References: <201692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201692#issuecomment-1319539169
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense to me, lets see if ofborg likes it:

@ofborg build haskell.packages.ghc94.ormolu haskell.packages.ghc94.fourmolu

Also, we generally ask that Haskell-related PRs come into the `haskell-updates` branch, which is why I changed the base branch.

(Although in this particular instance, I'm not sure if the current `haskell-updates` branch will be merged in before branch-off.  If you're hoping this fix will be included in 22.11, maybe you could send a backport to `release-22.11` after branch-off?)

_edit_: ofborg is failing because the underlying `haskell-updates` branch needs to be fixed for libs like ghc-lib-parser.  Let me try to do that now.
