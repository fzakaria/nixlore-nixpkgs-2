From: "Harrison Houghton" <hora.rhino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] zeroc-ice: share meta definition and clarify license
Date: Tue, 24 Aug 2021 00:17:07 +0000
Message-ID: <135489.patch.add07c99934e@nixpkgs.nixlore.dev>
In-Reply-To: <135489@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489/commits/add07c99934e62b61a229f1d54a3097a395b7708
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zeroc-ice/3.6.nix     | 8 ++------
 pkgs/development/libraries/zeroc-ice/default.nix | 2 +-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/zeroc-ice/3.6.nix b/pkgs/development/libraries/zeroc-ice/3.6.nix
index b281cf9d43a5..e8082e50447a 100644
--- a/pkgs/development/libraries/zeroc-ice/3.6.nix
+++ b/pkgs/development/libraries/zeroc-ice/3.6.nix
@@ -1,6 +1,7 @@
 { stdenv, lib, fetchFromGitHub
 , mcpp, bzip2, expat, openssl, db5
 , darwin, libiconv, Security
+, zeroc-ice # to share meta
 , cpp11 ? false
 }:
 
@@ -54,10 +55,5 @@ stdenv.mkDerivation rec {
     rm -rf $out/share/slice
   '';
 
-  meta = with lib; {
-    homepage = "http://www.zeroc.com/ice.html";
-    description = "The internet communications engine";
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-  };
+  inherit (zeroc-ice) meta;
 }
diff --git a/pkgs/development/libraries/zeroc-ice/default.nix b/pkgs/development/libraries/zeroc-ice/default.nix
index 746aea584e8d..26a2ebf223fd 100644
--- a/pkgs/development/libraries/zeroc-ice/default.nix
+++ b/pkgs/development/libraries/zeroc-ice/default.nix
@@ -67,7 +67,7 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.zeroc.com/ice.html";
     description = "The internet communications engine";
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
     platforms = platforms.unix;
     maintainers = with maintainers; [ abbradar ];
   };
