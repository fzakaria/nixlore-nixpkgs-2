From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vte: add option to build without gtk
Date: Wed, 19 Jul 2023 12:02:45 +0000
Message-ID: <244335.patch.11d86af2f296@nixpkgs.nixlore.dev>
In-Reply-To: <244335@nixpkgs.nixlore.dev>
References: <244335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244335/commits/11d86af2f29649f94240774626b3f7d0d9981355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vte/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index e02d7973c6e9..129e07903fff 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -32,7 +32,8 @@ stdenv.mkDerivation rec {
   pname = "vte";
   version = "0.72.2";
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [ "out" "dev" ]
+    ++ lib.optional (gtkVersion != null) "devdoc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
@@ -73,9 +74,10 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
-  propagatedBuildInputs = assert (gtkVersion == "3" || gtkVersion == "4"); [
+  propagatedBuildInputs = assert (gtkVersion == "3" || gtkVersion == "4" || gtkVersion == null);
     # Required by vte-2.91.pc.
-    (if gtkVersion == "3" then gtk3 else gtk4)
+    lib.optional (gtkVersion != null) (if gtkVersion == "3" then gtk3 else gtk4)
+  ++ [
     glib
     pango
   ];
@@ -87,6 +89,9 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals (gtkVersion == "4") [
     "-Dgtk3=false"
     "-Dgtk4=true"
+  ] ++ lib.optionals (gtkVersion == null) [
+    "-Dgtk3=false"
+    "-Dgtk4=false"
   ] ++ lib.optionals stdenv.isDarwin [
     # -Bsymbolic-functions is not supported on darwin
     "-D_b_symbolic_functions=false"
