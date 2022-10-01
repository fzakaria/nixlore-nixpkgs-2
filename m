From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Sat, 01 Oct 2022 22:05:14 +0000
Message-ID: <191618.c1264491765@nixpkgs.nixlore.dev>
In-Reply-To: <191618@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#issuecomment-1264491765
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tasty-hspec` seems to hit a possible Cabal bug:
> 
> 
> The additional `hspec-core-2.10.6-1YaOpTrOnZw95xaaCyezQr` it complains about doesn't seem to actually exist.

I've hit that while hacking on other things. I believe it's caused by doing overrides of the inputs of one package without changing the versions in the rest of the package set. 

Maybe it's worth looking at the transitive inputs of that derivation to confirm that this isn't a Nix level mistake.
