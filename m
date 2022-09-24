From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Sat, 24 Sep 2022 07:19:31 +0000
Message-ID: <192273.c1256891756@nixpkgs.nixlore.dev>
In-Reply-To: <192273@nixpkgs.nixlore.dev>
References: <192273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192273#issuecomment-1256891756
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only failure was `base-compat` (and its dependees), which also fails on `x86_64-linux` for me ([and for OfBorg](https://github.com/NixOS/nixpkgs/pull/192273/checks?check_run_id=8525772867)).

That is pretty much expected, the package set overrides for ghcHEAD are very much outdated.

> `ghc-9.3.20220406` builds on `powerpc64le-linux` with no problems.

Can you pull `haskell-updates` again and build `ghc-9.5.20220921` which I'm interested in – it has to use the new hadrian build system. So far cross has regressed and `x86_64-darwin` native.
