From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] icecat-bin: fix default.nix
Date: Fri, 02 Jul 2021 08:14:46 +0000
Message-ID: <128961.patch.d569ee3a08f7@nixpkgs.nixlore.dev>
In-Reply-To: <128961@nixpkgs.nixlore.dev>
References: <128961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128961/commits/d569ee3a08f771ba776f36ff779b3d8169685a79
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/icecat-bin/default.nix  | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/browsers/icecat-bin/default.nix b/pkgs/applications/networking/browsers/icecat-bin/default.nix
index de5a852d186e..6f5da5b92a64 100644
--- a/pkgs/applications/networking/browsers/icecat-bin/default.nix
+++ b/pkgs/applications/networking/browsers/icecat-bin/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchzip
 , autoPatchelfHook
 , wrapGAppsHook
 , gnome2
@@ -45,18 +45,13 @@
 , at-spi2-core
 }:
 
-let
-  mirror = "https://mirror.tochlab.net/pub/gnu/gnuzilla";
-  name = "icecat";
-in
-
 stdenv.mkDerivation rec {
   pname = "icecat-bin";
   version = "60.7.0";
 
-  src = fetchurl {
-    url = "${mirror}/${version}/${name}-${version}.en-US.gnulinux-x86_64.tar.bz2";
-    sha256 = "sha256-Tw3/565dmKY71EsrDb05+T1gBWORIU6FZYkqsa3jaoU=";
+  src = fetchzip {
+    url = "https://mirror.tochlab.net/pub/gnu/gnuzilla/${version}/icecat-${version}.en-US.gnulinux-x86_64.tar.bz2";
+    sha256 = "sha256-bEapbQIcZXQ0Tip/X1Q0guowpr3wNDYsFbHGmTbc5mE=";
   };
 
   nativeBuildInputs = [
@@ -111,11 +106,11 @@ stdenv.mkDerivation rec {
 
   unpackPhase = ''
     mkdir -p $TMP/ $out/{opt,bin}
-    tar -xvf $src -C $TMP/
+    cp $src/* $TMP/ -r
   '';
 
   installPhase = ''
-    cp -r $TMP/icecat/* $out/opt/
+    cp -r $TMP/* $out/opt/
     ln -sf $out/opt/icecat-bin $out/bin/icecat
   '';
 
