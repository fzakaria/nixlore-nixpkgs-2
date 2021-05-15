From: "Felix Rath" <felixm.rath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbuild: 0.1.2-pre -> archived, fix build
Date: Sat, 15 May 2021 12:56:09 +0000
Message-ID: <123106.patch.7e1cfcea2cbb@nixpkgs.nixlore.dev>
In-Reply-To: <123106@nixpkgs.nixlore.dev>
References: <123106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123106/commits/7e1cfcea2cbbfb125bb3fa6f9d11a117dd8b211e
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the last available version as the project has been archived,
and fix the build.
---
 .../tools/xcbuild/add-missing-import.patch    | 10 ++++++++++
 pkgs/development/tools/xcbuild/default.nix    | 20 +++++++++++--------
 2 files changed, 22 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/tools/xcbuild/add-missing-import.patch

diff --git a/pkgs/development/tools/xcbuild/add-missing-import.patch b/pkgs/development/tools/xcbuild/add-missing-import.patch
new file mode 100644
index 000000000000..a3e5266d3080
--- /dev/null
+++ b/pkgs/development/tools/xcbuild/add-missing-import.patch
@@ -0,0 +1,10 @@
+--- source_orig/Libraries/plist/Sources/Format/Encoding.cpp	1970-01-01 01:00:01.000000000 +0100
++++ source/Libraries/plist/Sources/Format/Encoding.cpp	2021-05-15 14:39:14.135561458 +0200
+@@ -10,6 +10,7 @@
+ #include <plist/Format/unicode.h>
+ 
+ #include <cassert>
++#include <cstdlib>
+ 
+ #if defined(__linux__)
+ #include <endian.h>
diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
index af0f546eb82a..1b1af1961c2a 100644
--- a/pkgs/development/tools/xcbuild/default.nix
+++ b/pkgs/development/tools/xcbuild/default.nix
@@ -5,8 +5,8 @@ let
   googletest = fetchFromGitHub {
     owner  = "google";
     repo   = "googletest";
-    rev    = "43359642a1c16ad3f4fc575c7edd0cb935810815";
-    sha256 = "0y4xaah62fjr3isaryc3vfz3mn9xflr00vchdimj8785milxga4q";
+    rev    = "a2b8a8e07628e5fd60644b6dd99c1b5e7d7f1f47";
+    sha256 = "1jhxgx8vcf9nfrj82336q773x44hd8vmgkx0l6mcrqymxdwqv00w";
   };
 
   linenoise = fetchFromGitHub {
@@ -18,16 +18,14 @@ let
 in stdenv.mkDerivation {
   pname = "xcbuild";
 
-  # Once a version is released that includes
-  # https://github.com/facebook/xcbuild/commit/183c087a6484ceaae860c6f7300caf50aea0d710,
-  # we can stop doing this -pre thing.
-  version = "0.1.2-pre";
+  # The project has been archived on github, we build the last available revision
+  version = "archived";
 
   src = fetchFromGitHub {
     owner  = "facebook";
     repo   = "xcbuild";
-    rev    = "32b9fbeb69bfa2682bd0351ec2f14548aaedd554";
-    sha256 = "1xxwg2849jizxv0g1hy0b1m3i7iivp9bmc4f5pi76swsn423d41m";
+    rev    = "dbaee552d2f13640773eb1ad3c79c0d2aca7229c";
+    sha256 = "05ypbvrxrda2k1jhhwf4jg69510pglp9qrhp43jz4lwn22wx4szf";
   };
 
   prePatch = ''
@@ -36,6 +34,12 @@ in stdenv.mkDerivation {
     cp -r --no-preserve=all ${linenoise} ThirdParty/linenoise
   '';
 
+  patches = [
+    # add a missing `<cstdlib>` import
+    # Failure: https://hydra.nixos.org/build/142008015/nixlog/2
+    ./add-missing-import.patch
+  ];
+
   postPatch = lib.optionalString (!stdenv.isDarwin) ''
     # Avoid a glibc >= 2.25 deprecation warning that gets fatal via -Werror.
     sed 1i'#include <sys/sysmacros.h>' \
