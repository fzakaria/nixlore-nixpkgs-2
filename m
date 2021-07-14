From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Wed, 14 Jul 2021 02:54:06 +0000
Message-ID: <129606.c879545087@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-879545087
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 

> The bigger question is: Why does it work for non-musl?

Ah, this actually tripped me up the first time I saw it.

If you click the actual checkmarks, it takes you to the build that passed:

> [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/147740530)

This takes you to the passing build: https://hydra.nixos.org/build/147740530

However, if you click the link, it takes you to a search on Hydra with the job name:

> [haskell.compiler.integer-simple](https://hydra.nixos.org/eval/1685837?filter=haskell.compiler.integer-simple.ghc8104)

This takes you to https://hydra.nixos.org/eval/1685837?filter=haskell.compiler.integer-simple.ghc8104.  This filter matches 4 jobs, 3 of which are passing, 1 of which is failing.  The failing job is `pkgsMusl.haskell.compiler.integer-simple.ghc8104.x86_64-linux`, and the passing jobs are non-musl `haskell.compiler.integer-simple.ghc8104` on our three architectures.
