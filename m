From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <mcsinyx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gourou: init at 0.7.2
Date: Thu, 30 Jun 2022 07:40:39 +0000
Message-ID: <179678.patch.b774a842d490@nixpkgs.nixlore.dev>
In-Reply-To: <179678@nixpkgs.nixlore.dev>
References: <179678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179678/commits/b774a842d490ffa07d81b9bfcdd008e1e3be0039
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/gourou/base64.patch | 13 +++++
 pkgs/development/libraries/gourou/default.nix | 47 +++++++++++++++++++
 .../libraries/gourou/devendor.patch           | 44 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/libraries/gourou/base64.patch
 create mode 100644 pkgs/development/libraries/gourou/default.nix
 create mode 100644 pkgs/development/libraries/gourou/devendor.patch

diff --git a/pkgs/development/libraries/gourou/base64.patch b/pkgs/development/libraries/gourou/base64.patch
new file mode 100644
index 000000000000..17d99a79bd91
--- /dev/null
+++ b/pkgs/development/libraries/gourou/base64.patch
@@ -0,0 +1,13 @@
+diff --git a/src/bytearray.cpp b/src/bytearray.cpp
+index 0bfbbabff45e..427f3d275bdd 100644
+--- a/src/bytearray.cpp
++++ b/src/bytearray.cpp
+@@ -18,7 +18,7 @@
+ */
+ #include <string.h>
+ 
+-#include <base64/Base64.h>
++#include <base64.h>
+ 
+ #include <bytearray.h>
+ 
diff --git a/pkgs/development/libraries/gourou/default.nix b/pkgs/development/libraries/gourou/default.nix
new file mode 100644
index 000000000000..8be1578e6722
--- /dev/null
+++ b/pkgs/development/libraries/gourou/default.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, fetchgit, fetchurl
+, pugixml, updfparser, curl, openssl, libzip }:
+
+let
+  base64 = fetchurl {
+    url = "https://gist.githubusercontent.com/tomykaira/f0fd86b6c73063283afe550bc5d77594/raw/7d5a89229a525452e37504976a73c35fbaf2fe4d/Base64.h";
+    sha256 = "sha256-BKK+6mPEEEd4Y8c6GU2X6UB5fQ+3nPbUbEF8zQ6nGM4=";
+  };
+in stdenv.mkDerivation rec {
+  name = "gourou";
+  version = "0.7.2";
+
+  src = fetchgit {
+    url = "git://soutade.fr/libgourou";
+    rev = "v${version}";
+    sha256 = "sha256-jvvfrCuRggSPk7p/WtEaKRV7kILuZjUB1KEgaE4LStc=";
+  };
+
+  postUnpack = ''
+    cp ${base64} $sourceRoot/include/base64.h
+  '';
+
+  patches = [
+    ./base64.patch # vendor base64 header file
+    ./devendor.patch # devendor pugixml and updfparser
+  ];
+
+  buildInputs = [ pugixml updfparser curl openssl libzip ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt $out/include include/libgourou*.h
+    install -Dt $out/lib libgourou.so
+    install -Dt $out/bin utils/acsmdownloader
+    install -Dt $out/bin utils/adept_{activate,loan_mgt,remove}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Implementation of Adobe's ADEPT protocol for ePub/PDF DRM";
+    homepage = "https://indefero.soutade.fr/p/libgourou";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ McSinyx ];
+    platforms = platforms.all;
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/development/libraries/gourou/devendor.patch b/pkgs/development/libraries/gourou/devendor.patch
new file mode 100644
index 000000000000..12c7cc43d58e
--- /dev/null
+++ b/pkgs/development/libraries/gourou/devendor.patch
@@ -0,0 +1,44 @@
+diff --git a/Makefile b/Makefile
+index fac27c2da1db..35439fefd8e1 100644
+--- a/Makefile
++++ b/Makefile
+@@ -2,10 +2,8 @@
+ AR ?= $(CROSS)ar
+ CXX ?= $(CROSS)g++
+ 
+-UPDFPARSERLIB = ./lib/updfparser/libupdfparser.a
+-
+-CXXFLAGS=-Wall -fPIC -I./include -I./lib -I./lib/pugixml/src/ -I./lib/updfparser/include
+-LDFLAGS = $(UPDFPARSERLIB)
++CXXFLAGS=-Wall -fPIC -I./include
++LDFLAGS = -lpugixml -lupdfparser
+ 
+ BUILD_STATIC ?= 0
+ BUILD_SHARED ?= 1
+@@ -36,10 +34,10 @@ TARGETDIR   := bin
+ SRCEXT      := cpp
+ OBJEXT      := o
+ 
+-SOURCES      = src/libgourou.cpp src/user.cpp src/device.cpp src/fulfillment_item.cpp src/loan_token.cpp src/bytearray.cpp src/pugixml.cpp
++SOURCES      = src/libgourou.cpp src/user.cpp src/device.cpp src/fulfillment_item.cpp src/loan_token.cpp src/bytearray.cpp
+ OBJECTS     := $(patsubst $(SRCDIR)/%,$(BUILDDIR)/%,$(SOURCES:.$(SRCEXT)=.$(OBJEXT)))
+ 
+-all: lib obj $(TARGETS)
++all: obj $(TARGETS)
+ 
+ lib:
+ 	mkdir lib
+@@ -56,10 +54,10 @@ $(BUILDDIR)/%.$(OBJEXT): $(SRCDIR)/%.$(SRCEXT)
+ 
+ libgourou: libgourou.a libgourou.so
+ 
+-libgourou.a: $(OBJECTS) $(UPDFPARSERLIB)
+-	$(AR) crs $@ obj/*.o  $(UPDFPARSERLIB)
++libgourou.a: $(OBJECTS)
++	$(AR) crs $@ obj/*.o
+ 
+-libgourou.so: $(OBJECTS) $(UPDFPARSERLIB)
++libgourou.so: $(OBJECTS)
+ 	$(CXX) obj/*.o $(LDFLAGS) -o $@ -shared
+ 
+ build_utils:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8fe760e6265..568a1726759a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17889,6 +17889,8 @@ with pkgs;
 
   elementary-cmake-modules = callPackage ../development/libraries/elementary-cmake-modules { };
 
+  gourou = callPackage ../development/libraries/gourou { };
+
   gtk2 = callPackage ../development/libraries/gtk/2.x.nix {
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
   };
