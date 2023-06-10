From: "Tom Hall" <tahall256@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arianna: 1.0.1 -> 1.1.0
Date: Sat, 10 Jun 2023 12:52:46 +0000
Message-ID: <237034.patch.47a4393b9a41@nixpkgs.nixlore.dev>
In-Reply-To: <237034@nixpkgs.nixlore.dev>
References: <237034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237034/commits/47a4393b9a4184cfd5a23ed9c22600877e4d008e
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch source from kde mirror.
Add kitemmodels dependency
---
 pkgs/applications/misc/arianna/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/arianna/default.nix b/pkgs/applications/misc/arianna/default.nix
index cf5ff876bd42..d8faf1e9a292 100644
--- a/pkgs/applications/misc/arianna/default.nix
+++ b/pkgs/applications/misc/arianna/default.nix
@@ -1,6 +1,6 @@
 { lib
 , mkDerivation
-, fetchFromGitLab
+, fetchurl
 , cmake
 , extra-cmake-modules
 , pkg-config
@@ -8,6 +8,7 @@
 , kfilemetadata
 , kirigami2
 , kirigami-addons
+, kitemmodels
 , kquickcharts
 , plasma-framework
 , qqc2-desktop-style
@@ -19,14 +20,11 @@
 
 mkDerivation rec {
   pname = "arianna";
-  version = "1.0.1";
+  version = "1.1.0";
 
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "graphics";
-    repo = "arianna";
-    rev = "v${version}";
-    hash = "sha256-IETqKVIWeICFgqmBSVz8ea8100hHGXIo5S3O0OaIC04=";
+  src = fetchurl {
+    url = "mirror://kde/stable/arianna/arianna-${version}.tar.xz";
+    hash = "sha256-C60PujiUTyw2DwImu8PVmU687CP9CuWZ+d8LuZKthKY=";
   };
 
   nativeBuildInputs = [
@@ -40,6 +38,7 @@ mkDerivation rec {
     kfilemetadata
     kirigami2
     kirigami-addons
+    kitemmodels
     kquickcharts
     plasma-framework
     qqc2-desktop-style
