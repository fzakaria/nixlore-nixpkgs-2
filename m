From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.geonames: Use devdoc for documentation instead
Date: Tue, 05 Sep 2023 11:10:16 +0000
Message-ID: <253407.patch.0bcb16f89702@nixpkgs.nixlore.dev>
In-Reply-To: <253407@nixpkgs.nixlore.dev>
References: <253407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253407/commits/0bcb16f897020ab7e5c2a8b981287090523ad0b8
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which is apparently a thing that already handles gtk-doc documentation moving, and
more closely aligns with upstream's feedback on the merge request.
---
 pkgs/desktops/lomiri/development/geonames/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
index b3ee9dc25ef7b..ee4a3b77b72ba 100644
--- a/pkgs/desktops/lomiri/development/geonames/default.nix
+++ b/pkgs/desktops/lomiri/development/geonames/default.nix
@@ -36,16 +36,16 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals withExamples [
     "bin"
   ] ++ lib.optionals withDocumentation [
-    "doc"
+    "devdoc"
   ];
 
   patches = [
     # Improves install locations of demo & docs
     # Remove when https://gitlab.com/ubports/development/core/geonames/-/merge_requests/3 merged & in release
     (fetchpatch {
-      name = "0001-geonames-Use-GNUInstallDirs-more.patch";
-      url = "https://gitlab.com/OPNA2608/geonames/-/commit/e64a391fc213b2629da1c8bbf975fd62a2973c51.patch";
-      hash = "sha256-HPYDtIy1WUrZLPzvKh4aezrT/LniZkNX+PeQ9YB85RY=";
+      name = "0001-geonames-Use-CMAKE_INSTALL_BINDIR-for-install.patch";
+      url = "https://gitlab.com/OPNA2608/geonames/-/commit/3bca6d4d02843aed851a0a7480d5cd5ac02b4cda.patch";
+      hash = "sha256-vwffuMKpIqymYaiGEvnNeVXLmnz5e4aBpg55fnNbjKs=";
     })
   ];
 
