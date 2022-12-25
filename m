From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles: fix gstreamer for 32 bit
Date: Sun, 25 Dec 2022 12:59:09 +0000
Message-ID: <207687.patch.045320402e04@nixpkgs.nixlore.dev>
In-Reply-To: <207687@nixpkgs.nixlore.dev>
References: <207687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207687/commits/045320402e041a7b000e9a87ab74d7ee97668273
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bottles/fhsenv.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
index 43923c99eae3..8eb74c9762b2 100644
--- a/pkgs/applications/misc/bottles/fhsenv.nix
+++ b/pkgs/applications/misc/bottles/fhsenv.nix
@@ -3,6 +3,7 @@
 , symlinkJoin
 , bottles-unwrapped
 , gst_all_1
+, pkgsi686Linux
 , extraPkgs ? pkgs: [ ]
 , extraLibraries ? pkgs: [ ]
 }:
@@ -94,7 +95,10 @@ let fhsEnv = {
     # Remove if merged https://github.com/bottlesdevs/Bottles/pull/2415
     export BOTTLES_USE_SYSTEM_GSTREAMER=1
     # Dirty hack, may be related with https://github.com/NixOS/nixpkgs/issues/148007
-    export GST_PLUGIN_PATH=${ lib.makeSearchPath "lib/gstreamer-1.0" (with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ]) }
+    export GST_PLUGIN_PATH=${ lib.makeSearchPath "lib/gstreamer-1.0" (
+      with gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ]
+      ++ (with pkgsi686Linux.gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ])
+    )}
   '';
 };
 in
