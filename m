From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Haskell updates
Date: Tue, 25 May 2021 01:13:07 +0000
Message-ID: <123682.c847457848@nixpkgs.nixlore.dev>
In-Reply-To: <123682@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682#issuecomment-847457848
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we're getting the following errors:

- `maintained` and `mergeable` are failing on `hls-class-plugin` on Darwin in the tests? https://hydra.nixos.org/build/143476793 and https://hydra.nixos.org/build/143477746/nixlog/31 @maralorn (fixed in a1b16d9)
- `staticHaskellPackages` is failing when building on Darwin: https://hydra.nixos.org/build/143481342.  I guess this is to be expected?  Are static builds even supposed to work on Darwin? @sternenseemann @rnhmjoj (fixed in 66722bc)

A couple other unmaintained packages that are failing on x86_64-linux that people may care about:

- `hoogle` is failing on ghc901 because of deps: https://hydra.nixos.org/build/143468401
- `reflex` is failing because of `ghc-lib-parser`: https://hydra.nixos.org/build/143458615
