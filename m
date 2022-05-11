From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Wed, 11 May 2022 14:16:36 +0000
Message-ID: <137127.c1123830852@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1123830852
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream aims to get rid of make for 9.6 and 9.4 with make will not get CI. Make can already not bootstrap any GHC with 9.2.2. So for 9.4 we have two options:

* Package 9.0 bindists and continue using make, hope for the best
* Switch to hadrian

I think I'll see how much time I have on my hands when the first release candidate appears and go for one of those. At least switching to hadrian will present the opportunity to make a `common-hadrian.nix` to ease the maintenance of future GHC releases (see #123599).

Another problem is that starting with 9.4 all bindists will be hadrian which is a problem, since we haven't figured out how to make these find gmp yet (see https://github.com/NixOS/nixpkgs/pull/168003; **TODO** link GHC ticket).

cc fyi @NixOS/haskell @guibou
