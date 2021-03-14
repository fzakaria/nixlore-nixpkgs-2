From: "Jakub Janczak" <jakub.janczak@scrive.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pango: fix when x11 is disabled
Date: Sun, 14 Mar 2021 10:20:08 +0000
Message-ID: <116299.patch.1731aad86ad0@nixpkgs.nixlore.dev>
In-Reply-To: <116299@nixpkgs.nixlore.dev>
References: <116299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116299/commits/1731aad86ad0f372bd56abb3f4bd865a0e591a32
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pango/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 68511003215c..96c2ceb3f867 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -10,6 +10,7 @@ with lib;
 let
   pname = "pango";
   version = "1.47.0";
+  generateGtkDocs = !stdenv.isDarwin && x11Support;
 in stdenv.mkDerivation rec {
   name = "${pname}-${version}";
 
@@ -19,7 +20,7 @@ in stdenv.mkDerivation rec {
   };
 
   # FIXME: docs fail on darwin
-  outputs = [ "bin" "dev" "out" ] ++ optional (!stdenv.isDarwin) "devdoc";
+  outputs = [ "bin" "dev" "out" ] ++ optional generateGtkDocs "devdoc";
 
   nativeBuildInputs = [
     meson ninja
@@ -39,8 +40,8 @@ in stdenv.mkDerivation rec {
     optional x11Support libXft;
 
   mesonFlags = [
-    "-Dgtk_doc=${if stdenv.isDarwin then "false" else "true"}"
-  ] ++ lib.optionals stdenv.isDarwin [
+    "-Dgtk_doc=${if !generateGtkDocs then "false" else "true"}"
+  ] ++ lib.optionals (stdenv.isDarwin || !x11Support) [
     "-Dxft=disabled"  # only works with x11
   ];
 
