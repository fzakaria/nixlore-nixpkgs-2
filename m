From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Sun, 25 Jun 2023 22:22:12 +0000
Message-ID: <239357.c1606287411@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1606287411
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a fifth step, I tried applying `hsc2hs` directly to `Lib.hsc` - using both versions of `cc` - but also including Cabal's passing of `--lflag -lgmp` (as well as `--lflag=-L/lib --lflag=-L/usr/lib --lflag=-Wl,-R,/lib --lflag=-Wl,-R,/usr/lib`; these on their own have no adverse effect). For both versions of `cc`:
* GHC 9.2.7 passed
* GHC 9.4.5 failed

EDIT: I also tried with just `--lflag -lc` or just `--lflag -lm` but they did not trigger the adverse effect like just `--lflag -lgmp`.
