From: =?utf-8?q?Amy_de_Buitl=C3=A9ir?= <amy@nualeargais.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] yambar: support both wayland and x11
Date: Fri, 19 Nov 2021 00:53:37 +0000
Message-ID: <146568.patch.d0b9cd4c49b8@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568/commits/d0b9cd4c49b8fdc26fc9e9cb7c2c1991f332274a
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yambar/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/yambar/default.nix b/pkgs/applications/misc/yambar/default.nix
index 96b44dc8961a..4320b0d296b2 100644
--- a/pkgs/applications/misc/yambar/default.nix
+++ b/pkgs/applications/misc/yambar/default.nix
@@ -18,6 +18,7 @@
 , wayland-protocols
 , waylandSupport ? false
 # Xorg backend
+, x11Support ? true
 , libxcb
 , xcbutil
 , xcbutilcursor
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
     udev
     wayland
     wayland-protocols
-  ] ++ lib.optionals (!waylandSupport) [
+  ] ++ lib.optionals (x11Support) [
     xcbutil
     xcbutilcursor
     xcbutilerrors
@@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
   mesonBuildType = "release";
 
   mesonFlags = [
-    (mesonFeatureFlag "backend-x11" (!waylandSupport))
+    (mesonFeatureFlag "backend-x11" (x11Support))
     (mesonFeatureFlag "backend-wayland" waylandSupport)
   ];
 
