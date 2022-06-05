From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-good: add missing deps for qt5Support
Date: Sun, 05 Jun 2022 10:00:27 +0000
Message-ID: <176354.patch.013aeb90a9dc@nixpkgs.nixlore.dev>
In-Reply-To: <176354@nixpkgs.nixlore.dev>
References: <176354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176354/commits/013aeb90a9dc3682baeafbdd0118ae2f9bceded4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be63c20846d2f5dcef807cb2758df66e8f3ab753)
---
 pkgs/development/libraries/gstreamer/good/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 2d1144810b3a..e6e4464f28d9 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -74,6 +74,9 @@ stdenv.mkDerivation rec {
     glib
   ] ++ lib.optionals stdenv.isLinux [
     wayland-protocols
+  ] ++ lib.optionals qt5Support [
+    qt5.qttools.dev
+    qt5.qtbase.dev # For moc-qt5
   ];
 
   buildInputs = [
