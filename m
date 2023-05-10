From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-good: fix build with environment.noXlibs = true
Date: Wed, 10 May 2023 19:55:32 +0000
Message-ID: <231150.patch.42f6812f250a@nixpkgs.nixlore.dev>
In-Reply-To: <231150@nixpkgs.nixlore.dev>
References: <231150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231150/commits/42f6812f250a0092e657d6cfae3035b0a789aa71
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/good/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index c8efbbfd874c..58bbebcb4fab 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -34,6 +34,7 @@
 , qt6Support ? false, qt6
 , raspiCameraSupport ? false, libraspberrypi
 , enableJack ? true, libjack2
+, enableGl ? gst-plugins-base.glEnabled
 , libXdamage
 , libXext
 , libXfixes
@@ -147,6 +148,8 @@ stdenv.mkDerivation rec {
     "-Dqt5=disabled"
   ] ++ lib.optionals (!qt6Support) [
     "-Dqt6=disabled"
+  ] ++ lib.optionals (!enableGl) [
+    "-Dgl=disabled"
   ] ++ lib.optionals (!gtkSupport) [
     "-Dgtk3=disabled"
   ] ++ lib.optionals (!enableJack) [
