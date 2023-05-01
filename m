From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] skia: add version m87
Date: Mon, 01 May 2023 12:42:38 +0000
Message-ID: <229279.patch.42c4a493467f@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279/commits/42c4a493467fbaf2824836a4dbb952eaee86a433
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used by the current release of skia-python.
---
 pkgs/development/libraries/skia/m87.nix       | 14 ++++++++++
 .../libraries/skia/skia-deps-m87.nix          | 24 +++++++++++++++++
 .../libraries/skia/skia-m87-gcc12.patch       | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/libraries/skia/m87.nix
 create mode 100644 pkgs/development/libraries/skia/skia-deps-m87.nix
 create mode 100644 pkgs/development/libraries/skia/skia-m87-gcc12.patch

diff --git a/pkgs/development/libraries/skia/m87.nix b/pkgs/development/libraries/skia/m87.nix
new file mode 100644
index 000000000000..c6105159a3ba
--- /dev/null
+++ b/pkgs/development/libraries/skia/m87.nix
@@ -0,0 +1,14 @@
+{ lib, callPackage, fetchgit, gn }:
+
+(callPackage ./generic.nix {
+  version = "m87";
+  rev = "b95f800a2cc333528cab2e5fd4047b3539729e8a";  # chrome/m87 branch
+  hash = "sha256-PXBilKdU4/PWwwBdk0x4tMkAkz1yMrDMPZQBYCmEjao=";
+  depSrcs = import ./skia-deps-m87.nix { inherit fetchgit; };
+}).overrideAttrs (oldAttrs: {
+  patches = (oldAttrs.patches or [ ]) ++ [
+    # Fixes compilation on GCC 12
+    # https://chromium.googlesource.com/skia/+/cd397f3c4738beb61cfd1c611544d096a6f4fa36
+    ./skia-m87-gcc12.patch
+  ];
+})
diff --git a/pkgs/development/libraries/skia/skia-deps-m87.nix b/pkgs/development/libraries/skia/skia-deps-m87.nix
new file mode 100644
index 000000000000..b14c76d0829b
--- /dev/null
+++ b/pkgs/development/libraries/skia/skia-deps-m87.nix
@@ -0,0 +1,24 @@
+{ fetchgit }:
+# ./make-deps.sh 'angle2|dng_sdk|piex|sfntly' chrome/m87
+{
+  angle2 = fetchgit {
+    url = "https://chromium.googlesource.com/angle/angle.git";
+    rev = "fa082bb58ba756fe1c7538f8af2332ef70017097";
+    sha256 = "08skk85p7ga8nfh8cmyk7pgc5ymg25609wm82mkimpj8ahkq9zm6";
+  };
+  dng_sdk = fetchgit {
+    url = "https://android.googlesource.com/platform/external/dng_sdk.git";
+    rev = "c8d0c9b1d16bfda56f15165d39e0ffa360a11123";
+    sha256 = "1nlq082aij7q197i5646bi4vd2il7fww6sdwhqisv2cs842nyfwm";
+  };
+  piex = fetchgit {
+    url = "https://android.googlesource.com/platform/external/piex.git";
+    rev = "bb217acdca1cc0c16b704669dd6f91a1b509c406";
+    sha256 = "05ipmag6k55jmidbyvg5mkqm69zfw03gfkqhi9jnjlmlbg31y412";
+  };
+  sfntly = fetchgit {
+    url = "https://chromium.googlesource.com/external/github.com/googlei18n/sfntly.git";
+    rev = "b55ff303ea2f9e26702b514cf6a3196a2e3e2974";
+    sha256 = "1qi5rfzmwfrji46x95g6dsb03i1v26700kifl2hpgm3pqhr7afpz";
+  };
+}
diff --git a/pkgs/development/libraries/skia/skia-m87-gcc12.patch b/pkgs/development/libraries/skia/skia-m87-gcc12.patch
new file mode 100644
index 000000000000..d83d59f463f4
--- /dev/null
+++ b/pkgs/development/libraries/skia/skia-m87-gcc12.patch
@@ -0,0 +1,27 @@
+From 791db16a80586500c4841f307cc519b7b38243ab Mon Sep 17 00:00:00 2001
+From: Jordan Williams <jordan@jwillikers.com>
+Date: Tue, 26 Apr 2022 11:44:31 -0500
+Subject: [PATCH] Add missing include for std::begin and std::end in
+ SkParseColor.cpp
+
+(cherry picked from commit cd397f3c4738beb61cfd1c611544d096a6f4fa36)
+---
+ src/utils/SkParseColor.cpp | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/src/utils/SkParseColor.cpp b/src/utils/SkParseColor.cpp
+index 7260365b2c..b5a6aae359 100644
+--- a/src/utils/SkParseColor.cpp
++++ b/src/utils/SkParseColor.cpp
+@@ -8,6 +8,8 @@
+ 
+ #include "include/utils/SkParse.h"
+ 
++#include <iterator>
++
+ static constexpr const char* gColorNames[] = {
+     "aliceblue",
+     "antiquewhite",
+-- 
+2.38.4
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20b512021dbb..fa2052f3cef5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24958,6 +24958,7 @@ with pkgs;
 
   shine = callPackage ../development/libraries/shine { };
 
+  skia_m87 = callPackage ../development/libraries/skia/m87.nix { };
   skia_m102 = callPackage ../development/libraries/skia/m102.nix { };
   skia = skia_m102;
 
