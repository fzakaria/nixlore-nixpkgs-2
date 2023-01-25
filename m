From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poke: 2.4 -> 3.0
Date: Wed, 25 Jan 2023 22:03:21 +0000
Message-ID: <212675.patch.b9f438acaf9f@nixpkgs.nixlore.dev>
In-Reply-To: <212675@nixpkgs.nixlore.dev>
References: <212675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212675/commits/b9f438acaf9f380a8723b1b7116c590d6f7d0c97
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to drop autoreconfHook as it fails on complex gnulib plumbing `poke`
has. Resorted to calling `./autogen.sh` to recreate build system with
newer `autoconf`.

Changes: https://www.jemarch.net/poke-3.0-relnotes.html
---
 pkgs/applications/editors/poke/default.nix | 37 ++++++++++++++++++----
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
index 8f4bcfd67263..2be6cdf8ce49 100644
--- a/pkgs/applications/editors/poke/default.nix
+++ b/pkgs/applications/editors/poke/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
-, fetchurl
-, autoreconfHook
+, fetchgit
 , gettext
 , help2man
 , pkg-config
@@ -14,6 +13,10 @@
 , textStylingSupport ? true
 , dejagnu
 
+# to regenerate ./configure
+, autoconf, automake, libtool
+, flex, bison
+
 # update script only
 , writeScript
 }:
@@ -22,11 +25,13 @@ let
   isCross = stdenv.hostPlatform != stdenv.buildPlatform;
 in stdenv.mkDerivation rec {
   pname = "poke";
-  version = "2.4";
+  version = "3.0";
 
-  src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-hB4oWRfGc4zpgqaTDjDr6t7PsGVaedkYTxb4dqn+bkc=";
+  # Some files are missing in release tarball.
+  src = fetchgit {
+    url = "https://git.savannah.gnu.org/git/poke.git";
+    rev = "releases/poke-${version}";
+    hash = "sha256-t1qVXOLww3XPXnWhZ/0KanQqy8swUGy9Mt+aYug5TI8=";
   };
 
   outputs = [ "out" "dev" "info" "lib" ]
@@ -41,7 +46,6 @@ in stdenv.mkDerivation rec {
   strictDeps = true;
 
   nativeBuildInputs = [
-    autoreconfHook
     gettext
     pkg-config
     texinfo
@@ -50,6 +54,10 @@ in stdenv.mkDerivation rec {
   ] ++ lib.optionals guiSupport [
     makeWrapper
     tcl.tclPackageHook
+  ] ++ [
+    # for ./configure regeneration
+    autoconf automake libtool
+    flex bison
   ];
 
   buildInputs = [ boehmgc readline ]
@@ -72,9 +80,24 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # Workaround nixpkgs' dejagnu bug where incorrect target platform
+  # is passed due to a wrapping bug:
+  #   https://github.com/NixOS/nixpkgs/pull/212688
+  # TODO(trofi): remove in staging.
+  preCheck = ''
+    rm testsuite/poke.pkl/in-1.pk
+    rm testsuite/poke.pkl/in-2.pk
+    rm testsuite/poke.pkl/in-3.pk
+  '';
+
   doCheck = !isCross;
   nativeCheckInputs = lib.optionals (!isCross) [ dejagnu ];
 
+  # Bundled ./configure is missing support for aarch64-darwin.
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
   postInstall = ''
     moveToOutput share/emacs "$out"
     moveToOutput share/vim "$out"
