From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-plan-bounds: Unbreak, add myself as maintainer
Date: Wed, 30 Aug 2023 15:32:13 +0000
Message-ID: <242609.c1699402391@nixpkgs.nixlore.dev>
In-Reply-To: <242609@nixpkgs.nixlore.dev>
References: <242609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242609#issuecomment-1699402391
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed haskellPackages.cabal-plan got marked as broken entirely in https://github.com/NixOS/nixpkgs/commit/72573db36b51713115046b1831873b9da583017c (August 16), even though it seemingly is in some hydra jobset (pkgs/top-level/release-haskell.nix).

That is not very surprising since the package or its codependencies currently have no maintainer.

> Is there any plan on how to get this fixed? I assume haskellPackages.ghc is gonna stay at 9.4.x for the time being…

Yes, we will probably stick with 9.4 until at least 23.11.

Since cabal-plan-bounds is a leave package I think an overrideScope might work.
For cabal-plan as a library, this could become a problem. But we could at least get the tool working.
