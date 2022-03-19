From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: ghc921 -> ghc922
Date: Sat, 19 Mar 2022 18:49:48 +0000
Message-ID: <163426.c1073061884@nixpkgs.nixlore.dev>
In-Reply-To: <163426@nixpkgs.nixlore.dev>
References: <163426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163426#issuecomment-1073061884
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The available package versions are the same for all 5 package sets, we merely pick and choose different ones via overlays for different compiler versions some of the time. For better or worse the entire package set(s) is updated as a unit. This creates the situation where updating GHC 9.2 causes regressions in the 9.2 package set (`ghc-lib*` stops working), but updating the package set would certainly cause regressions in other package sets. There would certainly have been a hack to work around this, but I chose saving some maintainer time over shipping GHC 9.2.2 as quickly as possible in this instance.

In hindsight, it would have been possible to expose an additional `ghc922` package set in addition to an unchanged `ghc921` package set, maybe I'll go down this path the next time around.

If you absolutely need GHC 9.2.2 for something, I would assume — though without testing it  — that the GHC 9.2.2 experience on `haskell-updates` is comparable to the 9.2.1 experience on `master` (albeit lacking the little binary cache `master` has for `aarch64-darwin`).
