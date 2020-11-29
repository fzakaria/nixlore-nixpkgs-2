From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qjackctl: add `jackSession` option
Date: Sun, 29 Nov 2020 17:40:06 +0000
Message-ID: <105382.patch.c25347d89ef5@nixpkgs.nixlore.dev>
In-Reply-To: <105382@nixpkgs.nixlore.dev>
References: <105382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105382/commits/c25347d89ef54d9af265e03bf17371583befac5f
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qjackctl/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/qjackctl/default.nix b/pkgs/applications/audio/qjackctl/default.nix
index 8cb28dcfd5af..571fb0a09cc9 100644
--- a/pkgs/applications/audio/qjackctl/default.nix
+++ b/pkgs/applications/audio/qjackctl/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, mkDerivation, fetchurl, pkgconfig, alsaLib, libjack2, dbus, qtbase, qttools, qtx11extras }:
+{ stdenv, mkDerivation, fetchurl
+, pkg-config, alsaLib, libjack2, dbus, qtbase, qttools, qtx11extras
+# Enable jack session support
+, jackSession ? false
+}:
 
 mkDerivation rec {
   version = "0.6.3";
@@ -20,9 +24,12 @@ mkDerivation rec {
     dbus
   ];
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkg-config ];
 
-  configureFlags = [ "--enable-jack-version" ];
+  configureFlags = [
+    "--enable-jack-version"
+    (stdenv.lib.strings.enableFeature jackSession "jack-session")
+  ];
 
   meta = with stdenv.lib; {
     description = "A Qt application to control the JACK sound server daemon";
