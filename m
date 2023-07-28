From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.lomiri-download-manager: Apply review suggestions on comments
Date: Fri, 28 Jul 2023 15:53:16 +0000
Message-ID: <245900.patch.adfa9c95b2c0@nixpkgs.nixlore.dev>
In-Reply-To: <245900@nixpkgs.nixlore.dev>
References: <245900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245900/commits/adfa9c95b2c096253fb9ff22fc2058c6e2db263d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/lomiri-download-manager/default.nix     | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
index fdbebf234a80..ea2032c7fffa 100644
--- a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # Make documentation building optional
     # Remove when version > 0.1.2
     (fetchpatch {
       name = "0001-lomiri-download-manager-Make-documentation-build-optional.patch";
@@ -50,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-UztcBAAFXDX2j0X5D3kMp9q0vFm3/PblUAKPJ5nZyiY=";
     })
 
-    # Make documentation building optional
     # Remove when version > 0.1.2
     (fetchpatch {
       name = "0002-lomiri-download-manager-Upgrade-C++-standard-to-C++17.patch";
@@ -58,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-iA1sZhHI8Osgo1ofL5RTqgVzUG32zx0dU/28qcEqmQc=";
     })
 
-    # Fix version identification, make -Werror & tests optional
     # Remove when version > 0.1.2
     (fetchpatch {
       name = "0003-lomiri-download-manager-Bump-version-make-Werror-and-tests-optional.patch";
@@ -66,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-0BrJSKCvUhITwfln05OrHgHEpldbgBoh4rivAvw+qrc=";
     })
 
-    # Use GNUInstallDirs variables for
     # Remove when version > 0.1.2
     (fetchpatch {
       name = "0004-lomiri-download-manager-Use-GNUInstallDirs-variables-for-more-install-destinations.patch";
@@ -76,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # Patch cannot apply renames, only changes contents
+    # fetchpatch strips renames
     # Remove when version > 0.1.2
     for service in src/{uploads,downloads}/daemon/{lomiri-*-manager,lomiri-*-manager-systemd,com.lomiri.*}.service; do
       mv "$service" "$service".in
