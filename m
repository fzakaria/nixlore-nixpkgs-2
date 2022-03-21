From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchage: 1.0.1 -> 1.0.4
Date: Mon, 21 Mar 2022 17:07:00 +0000
Message-ID: <165137.patch.4b048b1f141e@nixpkgs.nixlore.dev>
In-Reply-To: <165137@nixpkgs.nixlore.dev>
References: <165137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165137/commits/4b048b1f141eecc51b846231425e9784e599a399
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/drobilla/patchage/-/releases
---
 pkgs/applications/audio/patchage/default.nix | 44 +++++++++++++++-----
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/audio/patchage/default.nix b/pkgs/applications/audio/patchage/default.nix
index f37cf8c5b32d..fffa05915a8e 100644
--- a/pkgs/applications/audio/patchage/default.nix
+++ b/pkgs/applications/audio/patchage/default.nix
@@ -1,24 +1,46 @@
-{ lib, stdenv, alsa-lib, boost, dbus-glib, fetchsvn, ganv, glibmm
-, gtkmm2, libjack2, pkg-config, python2, wafHook
+{ lib
+, stdenv
+, fetchFromGitLab
+, alsa-lib
+, boost
+, dbus-glib
+, ganv
+, glibmm
+, gtkmm2
+, libjack2
+, pkg-config
+, python3
+, wafHook
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "patchage";
-  version = "1.0.1";
-  src = fetchsvn {
-    url = "http://svn.drobilla.net/lad/trunk/patchage/";
-    rev = "5821";
-    sha256 = "1ar64l0sg468qzxj7i6ppgfqjpm92awcp5lzskamrf3ln17lrgj7";
+  version = "1.0.4";
+
+  src = fetchFromGitLab {
+    owner = "drobilla";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-feQXACsn2i2pJXs0EA9tIbtpl9Lxx5K4G7eG5VWuDV0=";
+    fetchSubmodules = true;
   };
 
   buildInputs = [
-    alsa-lib boost dbus-glib ganv glibmm gtkmm2 libjack2
-    pkg-config python2 wafHook
+    alsa-lib
+    boost
+    dbus-glib
+    ganv
+    glibmm
+    gtkmm2
+    libjack2
+    pkg-config
+    python3
+    wafHook
   ];
 
   meta = {
     description = "Modular patch bay for Jack and ALSA systems";
-    homepage = "http://non.tuxfamily.org";
+    homepage = "https://drobilla.net/software/patchage.html";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.nico202 ];
