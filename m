From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tellico: 3.3.0 -> 3.3.3
Date: Mon, 12 Oct 2020 05:09:45 +0000
Message-ID: <100291.patch.785074c2a6da@nixpkgs.nixlore.dev>
In-Reply-To: <100291@nixpkgs.nixlore.dev>
References: <100291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100291/commits/785074c2a6da5fcb4264befc9def041f4063f92b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tellico/default.nix | 40 ++++++++++++----------
 1 file changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
index 401f1f1d7188..6425be004186 100644
--- a/pkgs/applications/misc/tellico/default.nix
+++ b/pkgs/applications/misc/tellico/default.nix
@@ -18,21 +18,22 @@
 , poppler
 , makeWrapper
 , kdoctools
+, taglib
 }:
 
 mkDerivation rec {
   name = "tellico";
-  version = "3.3.0";
+  version = "3.3.3";
 
   src = fetchurl {
-    url = "https://tellico-project.org/files/tellico-${lib.versions.majorMinor version}.tar.xz";
-    sha256 = "1digkpvzrsbv5znf1cgzs6zkmysfz6lzs12n12mrrpgkcdxc426y";
+    # version 3.3.0 just uses 3.3 in its name
+    urls = [
+      "https://tellico-project.org/files/tellico-${version}.tar.xz"
+      "https://tellico-project.org/files/tellico-${lib.versions.majorMinor version}.tar.xz"
+    ];
+    sha256 = "sha256-9cdbUTa2Mt3/yNylOSdGjgDETD74sR0dU4C58uW0Y6o=";
   };
 
-  patches = [
-    ./hex.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
@@ -41,27 +42,28 @@ mkDerivation rec {
   ];
 
   buildInputs = [
-    kdelibs4support
-    solid
-    kxmlgui
+    cmake
+    exempi
+    extra-cmake-modules
     karchive
+    kdeApplications.libkcddb
+    kdelibs4support
     kfilemetadata
     khtml
     knewstuff
-    libksane
-    cmake
-    exempi
-    extra-cmake-modules
+    kxmlgui
     libcdio
-    kdeApplications.libkcddb
+    libksane
     poppler
+    solid
+    taglib
   ];
 
-  meta = {
+  meta = with lib; {
     description = "Collection management software, free and simple";
     homepage = "https://tellico-project.org/";
-    maintainers = with lib.maintainers; [ numkem ];
-    license = with lib.licenses; [ gpl2 gpl3 ];
-    platforms = lib.platforms.linux;
+    license = with licenses; [ gpl2 gpl3 ];
+    maintainers = with maintainers; [ numkem ];
+    platforms = platforms.linux;
   };
 }
