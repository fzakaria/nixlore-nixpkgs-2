From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] lib.systems.triples: remove exception for ghcjs-javascript (gnu-config now understands it)
Date: Wed, 31 May 2023 16:54:15 +0000
Message-ID: <235230.patch.8707d2cf2016@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/8707d2cf20162885629bb480385687f6770b6bcf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnu-config commit 6c78704d542cebfb56d17474fe9f8395e9defb94 added
upstream support for ghc's javascript triple, so we can remove the
exception now.
---
 lib/tests/triples.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
index 31930f4e749d..fa87a58581ab 100644
--- a/lib/tests/triples.nix
+++ b/lib/tests/triples.nix
@@ -79,11 +79,6 @@ let
       # We have been shipping Broadcom VC4 forks of gcc/binutils
       # using nonstandard triples since 4aa1ffae041bb9c65eb3067e9dbaaa70710ed100
       (canonicalize v) != "vc4-elf"
-
-      # This triple is special to GHC/Cabal/GHCJS and not recognized by autotools
-      # See: https://gitlab.haskell.org/ghc/ghc/-/commit/6636b670233522f01d002c9b97827d00289dbf5c
-      # https://github.com/ghcjs/ghcjs/issues/53
-      && (canonicalize v) != "javascript-unknown-ghcjs"
     ))
   ];
 in {
