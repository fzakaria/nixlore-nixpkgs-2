From: "Yuchen Guo" <yguo@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use finalAttrs
Date: Thu, 10 Aug 2023 09:22:18 +0000
Message-ID: <248320.patch.7629051c4fe4@nixpkgs.nixlore.dev>
In-Reply-To: <248320@nixpkgs.nixlore.dev>
References: <248320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248320/commits/7629051c4fe451d83a0900fe42627863b826cc05
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen Guo <yguo@posteo.net>
---
 pkgs/servers/news/inn/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/news/inn/default.nix b/pkgs/servers/news/inn/default.nix
index 0fd05bea730c..6f873fd64bfc 100644
--- a/pkgs/servers/news/inn/default.nix
+++ b/pkgs/servers/news/inn/default.nix
@@ -33,15 +33,12 @@
 , withZlib ? true
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "inn";
   version = "2.7.1";
 
-in stdenv.mkDerivation {
-  inherit pname version;
-
   src = fetchurl {
-    url = "https://downloads.isc.org/isc/inn/inn-${version}.tar.gz";
+    url = "https://downloads.isc.org/isc/inn/inn-${finalAttrs.version}.tar.gz";
     hash = "sha256-6ODKd/YPlQ8XR8gvcml918Jpe8aRtG91YgViVXldk/Q=";
   };
 
@@ -63,7 +60,7 @@ in stdenv.mkDerivation {
     inherit (perlPackages) MIMETools GD Encode DBDSQLite;
   };
 
-  nativeBuildInputs = [
+  buildInputs = [
     bison
     flex
     perl
@@ -88,8 +85,6 @@ in stdenv.mkDerivation {
     export CHOWNPROG=set CHGRPPROG=set
   '';
 
-  buildInputs = [ ];
-
   meta = {
     homepage = "https://www.eyrie.org/~eagle/software/inn/";
     description = "INN (InterNetNews) is a full-featured and flexible news server package";
@@ -97,4 +92,4 @@ in stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.ne9z ];
   };
-}
+})
