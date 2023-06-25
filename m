From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Sun, 25 Jun 2023 13:04:18 +0000
Message-ID: <239357.c1606082635@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1606082635
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try narrowing this down? Currently we have a lot of moving parts and so we'll have to narrow down the interaction of what parts causes this:

* Alpine
* Nixpkgs
* GHC
* Docker
* Stack
* Cabal

What's more it seems to me you have changed two components at the same time in your comparison (Alpine 3.17.2 and GHC 9.2.7 to Alpine 3.18.2 and GHC 9.4.5).

Can you try doing a comparison between the GHC versions in the same Alpine version and between Alpine versions with the same version of GHC? Additionally it'd be great if you could instead of reproducing this via stack in the dependencies (i.e. `clock`) have a dependency-less project that uses `hsc2hs` and is built *just* using cabal, reducing the amount of parts involved in this.

Neither the musl GHC 9.4.5 from nixpkgs nor the one from Alpine's repos on their own can trigger the issue according to my testing.
