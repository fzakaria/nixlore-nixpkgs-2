From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openxray: 1747-january-2023-rc3 -> 2088-august-2023-rc1
Date: Wed, 19 Jul 2023 22:58:31 +0000
Message-ID: <244426.patch.1fb2556e994c@nixpkgs.nixlore.dev>
In-Reply-To: <244426@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426/commits/1fb2556e994c3e549deea0330a2f72373d190a05
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openxray/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
index 05240dfb6b92..fde0e2eedf9c 100644
--- a/pkgs/games/openxray/default.nix
+++ b/pkgs/games/openxray/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , glew
 , freeimage
@@ -18,26 +17,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openxray";
-  version = "1747-january-2023-rc3";
+  version = "2088-august-2023-rc1";
 
   src = fetchFromGitHub {
     owner = "OpenXRay";
     repo = "xray-16";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-ip9CruOWk5T/dBDMcn9aOHbYaaZ+7VJw9U5GayiE7AE=";
+    hash = "sha256-f9EheVp05BAjjk3FIJjHVfm0piYiMYZJ9U156g2vhac=";
   };
 
-  patches = [
-    # Fix OpenGL shader lookup & linking
-    # Remove when in a tag
-    (fetchpatch {
-      name = "0001-openxray-Fix-resource-linking-again.patch";
-      url = "https://github.com/OpenXRay/xray-16/commit/88d2302b490ff62344c5ab4f8ba77260402cf4f4.patch";
-      hash = "sha256-JvOwnqTThYB41ndpGrW1jVUp7rcysCTHNCEyq1fTlrY=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
