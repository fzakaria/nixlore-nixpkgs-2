From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Thu, 04 Apr 2024 16:53:39 +0000
Message-ID: <243619.c2037715978@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2037715978
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test the changes to 9.4.8 and the tentative changes made to 9.6, I've successfully tested the following

- On x86_64: Building `#{git-annex,shellcheck,pandoc}` (so using 9.6.4) and `#haskell.packages.ghc948.{git-annex,ShellCheck,pandoc}` from this PR's commit https://github.com/NixOS/nixpkgs/commit/4e0921f5217f18d92373b4c9d5a8b9ee0ad62085.
- On riscv64: Overridden the ghc-9.6.3 binary of https://github.com/NixOS/nixpkgs/commit/6f791b432bd07e33f27a738f0d2f171f3a28de15 to use a registerised 9.6.3 bindist which I self-compiled on debian; overridden the 9.6.4 derivation to use 9.6.3 as the boot compiler; added the upstream commits https://gitlab.haskell.org/ghc/ghc/-/merge_requests/10714 and https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12286 as patches to 9.6.4; and built git-annex, shellcheck and pandoc using 9.6.4.

This is what I currently care about ;)
