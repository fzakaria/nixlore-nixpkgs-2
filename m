From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/64] nas: 1.9.4 -> 1.9.5
Date: Sun, 09 Apr 2023 21:36:04 +0000
Message-ID: <225505.patch.9b088b18ac6b@nixpkgs.nixlore.dev>
In-Reply-To: <225505@nixpkgs.nixlore.dev>
References: <225505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225505/commits/9b088b18ac6bce3cfd1853b3f08c488581da476a
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nas/default.nix | 57 ++++++++++++++++++++++++++----------
 1 file changed, 41 insertions(+), 16 deletions(-)

diff --git a/pkgs/servers/nas/default.nix b/pkgs/servers/nas/default.nix
index c5dba62c6e7c..e9355f489027 100644
--- a/pkgs/servers/nas/default.nix
+++ b/pkgs/servers/nas/default.nix
@@ -1,18 +1,43 @@
-{ lib, stdenv, fetchurl, imake, bison, flex, gccmakedep
-, xorgproto, libXau, libXt, libXext, libXaw, libXpm, xorgcffiles }:
-
-stdenv.mkDerivation rec {
+{ lib
+, stdenv
+, fetchurl
+, bison
+, flex
+, gccmakedep
+, imake
+, libXau
+, libXaw
+, libXext
+, libXpm
+, libXt
+, xorgcffiles
+, xorgproto
+}:
+
+stdenv.mkDerivation (self: {
   pname = "nas";
-  version = "1.9.4";
+  version = "1.9.5";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.src.tar.gz";
-    sha256 = "17dk0ckm6mp1ajc0cd6bwyi638ynw2f6bhbn7gynrs0wfmiyldng";
+    url = "mirror://sourceforge/nas/nas-${self.version}.tar.gz";
+    hash = "sha256-t4hK+zj+7AOhlr07fpxHuAPIMOzRDXRV6cl+Eiw3lEw=";
   };
 
-  nativeBuildInputs = [ imake bison flex gccmakedep ];
-
-  buildInputs = [ xorgproto libXau libXt libXext libXaw libXpm ];
+  nativeBuildInputs = [
+    bison
+    flex
+    gccmakedep
+    imake
+  ];
+
+  buildInputs = [
+    libXau
+    libXaw
+    libXext
+    libXpm
+    libXt
+    xorgproto
+  ];
 
   buildFlags = [ "WORLDOPTS=" "World" ];
 
@@ -20,14 +45,14 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     mv $out/${xorgcffiles}/* $out
-    rm -r $out/nix
+    rm -fr $out/nix
   '';
 
-  meta = with lib; {
-    description = "A network transparent, client/server audio transport system";
+  meta = {
     homepage = "http://radscan.com/nas.html";
-    license = licenses.mit;
+    description = "A network transparent, client/server audio transport system";
+    license = lib.licenses.mit;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
