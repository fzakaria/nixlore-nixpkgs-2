From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Sun, 25 Jun 2023 22:29:03 +0000
Message-ID: <239357.c1606290175@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1606290175
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann, I think I can be more specific, as follows:

* Applying `hsc2hs` directly to a simple `Lib.hsc` works fine for both 'GHC 9.2.7' and 'GHC 9.4.5', but ...
* if `hsc2hs` is instructed to pass `-lgmp` to the linker, it works fine for 'GHC 9.2.7' but gives rise to the segmentation fault problem for 'GHC 9.4.5'.
* When Cabal invokes `hsc2hs`, it instructs `hsc2hs` to pass `-lgmp` to the linker (as well as other `-l` options).

The creation of the Docker image [involves](https://github.com/fpco/alpine-haskell-stack/blob/master/Dockerfile):
~~~sh
apk add --no-cache gmp-dev
~~~
