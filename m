From: "Michael Gregson" <mgregson@conduit.financial>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tlaplus: remove jdk dependency
Date: Wed, 10 May 2023 19:53:41 +0000
Message-ID: <231149.patch.be76fb11c918@nixpkgs.nixlore.dev>
In-Reply-To: <231149@nixpkgs.nixlore.dev>
References: <231149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231149/commits/be76fb11c918c9b1b116e1b4ee7a84c0dcc80d28
X-GitHub-Login: mgregson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of b5d3526, this package fetches a pre-compiled TLA+ distribution
instead of compiling from source.
---
 pkgs/applications/science/logic/tlaplus/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/tlaplus/default.nix b/pkgs/applications/science/logic/tlaplus/default.nix
index abbcd417693e..5004e42a43ff 100644
--- a/pkgs/applications/science/logic/tlaplus/default.nix
+++ b/pkgs/applications/science/logic/tlaplus/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, adoptopenjdk-bin, jre }:
+{ lib, stdenv, fetchurl, makeWrapper, jre }:
 
 stdenv.mkDerivation rec {
   pname = "tlaplus";
@@ -10,7 +10,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ adoptopenjdk-bin ];
 
   dontUnpack = true;
   installPhase = ''
