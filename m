From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] bespokesynth: fix license violation #145607
Date: Fri, 05 Nov 2021 07:33:23 +0000
Message-ID: <144708.patch.9aaf6b46a524@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708/commits/9aaf6b46a524f7defb4a0a12bf686f20526a8ffd
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bespokesynth/default.nix | 11 ++++++++---
 pkgs/top-level/all-packages.nix                  |  4 ++++
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index 83653b74edd8..b612f8a1bf08 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -5,6 +5,10 @@
 , libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor
 , gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf
 , buildType ? "Release" # "Debug", or "Release"
+# It is not allowed to distribute binaries with the VST2 SDK plugin without a license
+# (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
+# Read more in https://github.com/NixOS/nixpkgs/issues/145607
+, enableVST2 ? false
 }:
 
 let
@@ -35,9 +39,8 @@ stdenv.mkDerivation rec {
   };
 
   cmakeFlags = [
-    "-DBESPOKE_VST2_SDK_LOCATION=${vst-sdk}/VST2_SDK"
     "-DCMAKE_BUILD_TYPE=${buildType}"
-  ];
+  ] ++ lib.optional enableVST2 "-DBESPOKE_VST2_SDK_LOCATION=${vst-sdk}/VST2_SDK";
 
   nativeBuildInputs = [ python3 makeWrapper cmake pkg-config ninja ];
 
@@ -84,7 +87,9 @@ stdenv.mkDerivation rec {
     description =
       "Software modular synth with controllers support, scripting and VST";
     homepage = "https://github.com/awwbees/BespokeSynth";
-    license = licenses.gpl3Plus;
+    license = with licenses; [
+      gpl3Plus
+    ] ++ lib.optional enableVST2 unfree;
     maintainers = with maintainers; [ astro tobiasBora ];
     platforms = platforms.all;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f546e13c93a..10c9c4d18f26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23924,6 +23924,10 @@ with pkgs;
 
   bespokesynth = callPackage ../applications/audio/bespokesynth { };
 
+  bespokesynth-with-vst2 = callPackage ../applications/audio/bespokesynth {
+    enableVST2 = true;
+  };
+
   bevelbar = callPackage ../applications/window-managers/bevelbar { };
 
   bibletime = libsForQt5.callPackage ../applications/misc/bibletime { };
