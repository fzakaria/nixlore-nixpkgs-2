From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] gst_all_1.gst-editing-services: 1.20.3 -> 1.22.2
Date: Sun, 16 Apr 2023 14:08:19 +0000
Message-ID: <226473.patch.46bf2c47f0ec@nixpkgs.nixlore.dev>
In-Reply-To: <226473@nixpkgs.nixlore.dev>
References: <226473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226473/commits/46bf2c47f0ecc9b9a9ff305ee3a116cb71e42317
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/ges/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
index 328c1830c701..5520bf70833c 100644
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ b/pkgs/development/libraries/gstreamer/ges/default.nix
@@ -10,23 +10,23 @@
 , gst-devtools
 , libxml2
 , flex
+, hotdoc
 , gettext
 , gobject-introspection
 }:
 
 stdenv.mkDerivation rec {
   pname = "gst-editing-services";
-  version = "1.20.3";
+  version = "1.22.2";
 
   outputs = [
     "out"
     "dev"
-    # "devdoc" # disabled until `hotdoc` is packaged in nixpkgs
   ];
 
   src = fetchurl {
     url = "https://gstreamer.freedesktop.org/src/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-X9iW3mn74kQh62sP+NL4tMPLo/MCXOrNMCFy85qKuqI=";
+    hash = "sha256-RTsUZPw4V94mmnyw69lmr+Ahcdl772cqC4oKbUPgzr8=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     flex
 
     # documentation
-    # TODO add hotdoc here
+    hotdoc
   ];
 
   buildInputs = [
@@ -55,10 +55,6 @@ stdenv.mkDerivation rec {
     gst-plugins-bad
   ];
 
-  mesonFlags = [
-    "-Ddoc=disabled" # `hotdoc` not packaged in nixpkgs as of writing
-  ];
-
   postPatch = ''
     patchShebangs \
       scripts/extract-release-date-from-doap-file.py
