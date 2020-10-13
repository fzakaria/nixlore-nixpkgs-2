From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jamin: Put version into variable, use variable interpolation
Date: Tue, 13 Oct 2020 08:54:16 +0000
Message-ID: <100395.patch.61b301b3268c@nixpkgs.nixlore.dev>
In-Reply-To: <100395@nixpkgs.nixlore.dev>
References: <100395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100395/commits/61b301b3268cbb8c121a81e51d29809bbc18d1ef
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/audio/jamin/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/jamin/default.nix b/pkgs/applications/audio/jamin/default.nix
index a9b423320a0e..57caf4672d38 100644
--- a/pkgs/applications/audio/jamin/default.nix
+++ b/pkgs/applications/audio/jamin/default.nix
@@ -2,11 +2,12 @@
 , makeWrapper, pkgconfig, perlPackages
 }:
 
-stdenv.mkDerivation {
-  name = "jamin-0.95.0";
+stdenv.mkDerivation rec {
+  version = "0.95.0";
+  name = "jamin-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/jamin/jamin-0.95.0.tar.gz";
+    url = "mirror://sourceforge/jamin/jamin-${version}.tar.gz";
     sha256 = "0g5v74cm0q3p3pzl6xmnp4rqayaymfli7c6z8s78h9rgd24fwbvn";
   };
 
