From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "gst_all_1.gst-plugins-good: add missing deps for qt5Support (#176246)"
Date: Sun, 05 Jun 2022 11:25:01 +0000
Message-ID: <176378.patch.f8ffee74ce49@nixpkgs.nixlore.dev>
In-Reply-To: <176378@nixpkgs.nixlore.dev>
References: <176378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176378/commits/f8ffee74ce49707a5fb3eeb612cf12c105392027
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cf3cb3c272d32eab56bcf7a7bca416c9cbbe578f.
---
 pkgs/development/libraries/gstreamer/good/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 25de793ceac8..18361f15ae80 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -76,9 +76,6 @@ stdenv.mkDerivation rec {
     qtbase
   ]) ++ lib.optionals stdenv.isLinux [
     wayland-protocols
-  ] ++ lib.optionals qt5Support [
-    qt5.qttools.dev
-    qt5.qtbase.dev # For moc-qt5
   ];
 
   buildInputs = [
