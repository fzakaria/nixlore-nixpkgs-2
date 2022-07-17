From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsForQt515.qtbase: try building with SDK 11.0
Date: Sun, 17 Jul 2022 15:45:17 +0000
Message-ID: <181862.patch.4441cd79335f@nixpkgs.nixlore.dev>
In-Reply-To: <181862@nixpkgs.nixlore.dev>
References: <181862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181862/commits/4441cd79335f06b559dc428cbee058890fa789f9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e66b718e696f..e5668513fed1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20627,13 +20627,9 @@ with pkgs;
     });
 
   qt515 = recurseIntoAttrs (makeOverridable
-    (import ../development/libraries/qt-5/5.15) {
-      inherit newScope;
-      inherit lib stdenv fetchurl fetchpatch fetchgit fetchFromGitHub makeSetupHook makeWrapper;
-      inherit bison cups dconf harfbuzz libGL perl gtk3;
-      inherit (gst_all_1) gstreamer gst-plugins-base;
+    (darwin.apple_sdk_11_0.callPackage ../development/libraries/qt-5/5.15) {
       inherit darwin;
-      inherit buildPackages;
+      inherit (gst_all_1) gstreamer gst-plugins-base;
     });
 
   libsForQt512 = recurseIntoAttrs (import ./qt5-packages.nix {
