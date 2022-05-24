From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Add buildFromCabalSdist (faster, tested)
Date: Tue, 24 May 2022 11:18:20 +0000
Message-ID: <174176.c1135785243@nixpkgs.nixlore.dev>
In-Reply-To: <174176@nixpkgs.nixlore.dev>
References: <174176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174176#issuecomment-1135785243
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a reason for adding those functions in another file then the original one?

It needs to access the package set for `buildHaskellPackages.cabal-install`, which is not something we can access in `haskell.lib`, unless there's some trickery I'm not aware of.

> How common do we think would people encounter breakage if we just changed the existing buildFromSdist?

It seems that `cabal sdist` does not support custom `./Setup sdist` behavior, so hypothetically, a package could have its own custom / customized `sdist` logic that the new function won't invoke. This seems unlikely though, as `cabal-install` command users would already be unable to use such custom logic.
