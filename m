From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catch2: 2.13.9 -> 3.1.0
Date: Thu, 04 Aug 2022 16:22:21 +0000
Message-ID: <185143.patch.4d802762e95a@nixpkgs.nixlore.dev>
In-Reply-To: <185143@nixpkgs.nixlore.dev>
References: <185143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185143/commits/4d802762e95a2ae4007e59a66e0b8477a498aadb
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/compactor/default.nix        | 4 ++--
 pkgs/applications/science/logic/potassco/clingcon.nix     | 4 ++--
 pkgs/development/libraries/audio/libkeyfinder/default.nix | 4 ++--
 pkgs/development/python-modules/rdkit/default.nix         | 6 +++---
 pkgs/development/tools/luaformatter/default.nix           | 5 +++--
 pkgs/development/tools/misc/cli11/default.nix             | 4 ++--
 pkgs/servers/http/trafficserver/default.nix               | 4 ++--
 pkgs/tools/archivers/arc_unpacker/default.nix             | 6 +++---
 pkgs/top-level/all-packages.nix                           | 3 ++-
 9 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/networking/compactor/default.nix b/pkgs/applications/networking/compactor/default.nix
index f13d3d321a15..570bcde1cf1b 100644
--- a/pkgs/applications/networking/compactor/default.nix
+++ b/pkgs/applications/networking/compactor/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub
 , asciidoctor, autoreconfHook, pkg-config
-, boost, libctemplate, libmaxminddb, libpcap, libtins, openssl, protobuf, xz, zlib, catch2
+, boost, libctemplate, libmaxminddb, libpcap, libtins, openssl, protobuf, xz, zlib, catch2_2
 , cbor-diag, cddl, diffutils, file, mktemp, netcat, tcpdump, wireshark-cli
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs test-scripts/
-    cp ${catch2}/include/catch2/catch.hpp tests/catch.hpp
+    cp ${catch2_2}/include/catch2/catch.hpp tests/catch.hpp
   '';
 
   preConfigure = ''
diff --git a/pkgs/applications/science/logic/potassco/clingcon.nix b/pkgs/applications/science/logic/potassco/clingcon.nix
index 2238e490a603..0362983ccb97 100644
--- a/pkgs/applications/science/logic/potassco/clingcon.nix
+++ b/pkgs/applications/science/logic/potassco/clingcon.nix
@@ -2,7 +2,7 @@
 , fetchFromGitHub
 , cmake
 , clingo
-, catch2
+, catch2_2
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    cp ${catch2}/include/catch2/catch.hpp libclingcon/tests/catch.hpp
+    cp ${catch2_2}/include/catch2/catch.hpp libclingcon/tests/catch.hpp
   '';
 
   nativeBuildInputs = [ cmake clingo ];
diff --git a/pkgs/development/libraries/audio/libkeyfinder/default.nix b/pkgs/development/libraries/audio/libkeyfinder/default.nix
index 65e4d0fb15ee..824c1c4a1561 100644
--- a/pkgs/development/libraries/audio/libkeyfinder/default.nix
+++ b/pkgs/development/libraries/audio/libkeyfinder/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fftw, catch2 }:
+{ lib, stdenv, fetchFromGitHub, cmake, fftw, catch2_2 }:
 
 stdenv.mkDerivation rec {
   pname = "libkeyfinder";
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ fftw ];
 
-  checkInputs = [ catch2 ];
+  checkInputs = [ catch2_2 ];
 
   doCheck = true;
 
diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index 4916afc5861a..adff5cbfec9d 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -4,7 +4,7 @@
 , fetchzip
 , cmake
 , boost
-, catch2
+, catch2_2
 , inchi
 , cairo
 , eigen
@@ -74,7 +74,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     boost
-    catch2
+    catch2_2
     inchi
     eigen
     cairo
@@ -106,7 +106,7 @@ buildPythonPackage rec {
   '';
 
   cmakeFlags = [
-    "-DCATCH_DIR=${catch2}/include/catch2"
+    "-DCATCH_DIR=${catch2_2}/include/catch2"
     "-DINCHI_LIBRARY=${inchi}/lib/libinchi.so"
     "-DINCHI_LIBRARIES=${inchi}/lib/libinchi.so"
     "-DINCHI_INCLUDE_DIR=${inchi}/include/inchi"
diff --git a/pkgs/development/tools/luaformatter/default.nix b/pkgs/development/tools/luaformatter/default.nix
index 00d96a687a63..ec707839cae7 100644
--- a/pkgs/development/tools/luaformatter/default.nix
+++ b/pkgs/development/tools/luaformatter/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, substituteAll, antlr4, libargs, catch2, cmake, libyamlcpp }:
+{ lib, stdenv, fetchFromGitHub, substituteAll, antlr4, libargs, catch2_2, cmake, libyamlcpp }:
 
 stdenv.mkDerivation rec {
   pname = "luaformatter";
@@ -15,7 +15,8 @@ stdenv.mkDerivation rec {
     (substituteAll {
       src = ./fix-lib-paths.patch;
       antlr4RuntimeCpp = antlr4.runtime.cpp.dev;
-      inherit libargs catch2 libyamlcpp;
+      catch2 = catch2_2;
+      inherit libargs libyamlcpp;
     })
   ];
 
diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
index 67cdfb2c68ef..acfe51fc34b0 100644
--- a/pkgs/development/tools/misc/cli11/default.nix
+++ b/pkgs/development/tools/misc/cli11/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , boost
-, catch2
+, catch2_2
 , cmake
 , gtest
 , python3
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  checkInputs = [ boost python3 catch2 ];
+  checkInputs = [ boost python3 catch2_2 ];
 
   doCheck = true;
 
diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
index 083d165d5ba0..b12eb783af7c 100644
--- a/pkgs/servers/http/trafficserver/default.nix
+++ b/pkgs/servers/http/trafficserver/default.nix
@@ -13,7 +13,7 @@
 , python3
 , xz
 , zlib
-, catch2
+, catch2_2
 # recommended dependencies
 , withHwloc ? true
 , hwloc
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
 
     # TODO: remove after the following change has been released
     # https://github.com/apache/trafficserver/pull/8683
-    cp ${catch2}/include/catch2/catch.hpp tests/include/catch.hpp
+    cp ${catch2_2}/include/catch2/catch.hpp tests/include/catch.hpp
   '' + lib.optionalString stdenv.isLinux ''
     substituteInPlace configure \
       --replace '/usr/include/linux' '${linuxHeaders}/include/linux'
diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
index 561567f8b154..c80481029120 100644
--- a/pkgs/tools/archivers/arc_unpacker/default.nix
+++ b/pkgs/tools/archivers/arc_unpacker/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, makeWrapper, boost, libpng, libiconv
-, libjpeg, zlib, openssl, libwebp, catch2 }:
+, libjpeg, zlib, openssl, libwebp, catch2_2 }:
 
 stdenv.mkDerivation rec {
   pname = "arc_unpacker";
@@ -12,12 +12,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-STbdWH7Mr3gpOrZvujblYrIIKEWBHzy1/BaNuh4teI8=";
   };
 
-  nativeBuildInputs = [ cmake makeWrapper catch2 ];
+  nativeBuildInputs = [ cmake makeWrapper catch2_2 ];
   buildInputs = [ boost libpng libjpeg zlib openssl libwebp ]
     ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
   postPatch = ''
-    cp ${catch2}/include/catch2/catch.hpp tests/test_support/catch.h
+    cp ${catch2_2}/include/catch2/catch.hpp tests/test_support/catch.h
   '';
 
   checkPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74576c8f7b8e..b604522a2b40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3120,9 +3120,10 @@ with pkgs;
 
   catch = callPackage ../development/libraries/catch { };
 
-  catch2 = callPackage ../development/libraries/catch2 { };
+  catch2_2 = callPackage ../development/libraries/catch2 { };
 
   catch2_3 = callPackage ../development/libraries/catch2/3.nix { };
+  catch2 = catch2_3;
 
   catdoc = callPackage ../tools/text/catdoc { };
 
