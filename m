From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] abseil-cpp: lock in provided vocabulary types
Date: Sat, 13 Aug 2022 20:04:28 +0000
Message-ID: <186490.patch.78f923062d6f@nixpkgs.nixlore.dev>
In-Reply-To: <186490@nixpkgs.nixlore.dev>
References: <186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186490/commits/78f923062d6f1fb2778c41467685678aeb45b318
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abseil provides a special header that allows software distributions
to override compile option dependent features. If this file is left
as-is downstream packages will usually fail to link due to undefined
references.

See the upstream documentation for a more comprehensive explanation:
https://github.com/abseil/abseil-cpp/blob/lts_2021_11_02/absl/base/options.h

Up till now we allowed to bulid abseil itself with different C++
Standards to overcome this problem, but that approach didn't fully
solve it:

 * The override is an optional argument, so its easy to overlook.
 * Processes that see multiple variants of the library (becausse
   they get pulled into the closure by different dependencies) are
   subject to undefined behavior.
---
 .../libraries/abseil-cpp/202103.nix            | 18 ++++++++++++++----
 .../libraries/abseil-cpp/202111.nix            | 18 ++++++++++++++----
 pkgs/top-level/all-packages.nix                | 14 +++-----------
 3 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/abseil-cpp/202103.nix b/pkgs/development/libraries/abseil-cpp/202103.nix
index d2a1f389324c..74f28160f084 100644
--- a/pkgs/development/libraries/abseil-cpp/202103.nix
+++ b/pkgs/development/libraries/abseil-cpp/202103.nix
@@ -4,7 +4,6 @@
 , fetchpatch
 , cmake
 , static ? stdenv.hostPlatform.isStatic
-, cxxStandard ? null
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +14,19 @@ stdenv.mkDerivation rec {
     owner = "abseil";
     repo = "abseil-cpp";
     rev = version;
-    sha256 = "sha256-fcxPhuI2eL/fnd6nT11p8DpUNwGNaXZmd03yOiZcOT0=";
+    sha256 = "sha256-rLEd0HYWfPIDIhZbsBDqG8lads6kKaTMVJEEegPOz+o=";
+    # Make sure to use the provided implementations of C++17 types.
+    # Without this setting libraries compiled with different C++ standards
+    # will not be ABI compatible.
+    # Done here because the src attribute is reused in tensorflow-lite and
+    # dragonflydb.
+    postFetch = ''
+      substituteInPlace $out/absl/base/options.h \
+        --replace "ABSL_OPTION_USE_STD_ANY 2" "ABSL_OPTION_USE_STD_ANY 0" \
+        --replace "ABSL_OPTION_USE_STD_OPTIONAL 2" "ABSL_OPTION_USE_STD_OPTIONAL 0" \
+        --replace "ABSL_OPTION_USE_STD_STRING_VIEW 2" "ABSL_OPTION_USE_STD_STRING_VIEW 0" \
+        --replace "ABSL_OPTION_USE_STD_VARIANT 2" "ABSL_OPTION_USE_STD_VARIANT 0"
+    '';
   };
 
   patches = [
@@ -29,8 +40,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
-  ] ++ lib.optionals (cxxStandard != null) [
-    "-DCMAKE_CXX_STANDARD=${cxxStandard}"
+    "-DABSL_PROPAGATE_CXX_STD=ON"
   ];
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/libraries/abseil-cpp/202111.nix b/pkgs/development/libraries/abseil-cpp/202111.nix
index d40ca0bd4ab2..cbb5a07f6bee 100644
--- a/pkgs/development/libraries/abseil-cpp/202111.nix
+++ b/pkgs/development/libraries/abseil-cpp/202111.nix
@@ -4,7 +4,6 @@
 , fetchpatch
 , cmake
 , static ? stdenv.hostPlatform.isStatic
-, cxxStandard ? null
 }:
 
 stdenv.mkDerivation rec {
@@ -15,13 +14,24 @@ stdenv.mkDerivation rec {
     owner = "abseil";
     repo = "abseil-cpp";
     rev = version;
-    sha256 = "sha256-sSXT6D4JSrk3dA7kVaxfKkzOMBpqXQb0WbMYWG+nGwk=";
+    sha256 = "sha256-jKaCo000Ah6IsYSepHyuPOZLDt6FXtXlX1tmOtzhv3Q=";
+    # Make sure to use the provided implementations of C++17 types.
+    # Without this setting libraries compiled with different C++ standards
+    # will not be ABI compatible.
+    # Done here because the src attribute is reused in tensorflow-lite and
+    # dragonflydb.
+    postFetch = ''
+      substituteInPlace $out/absl/base/options.h \
+        --replace "ABSL_OPTION_USE_STD_ANY 2" "ABSL_OPTION_USE_STD_ANY 0" \
+        --replace "ABSL_OPTION_USE_STD_OPTIONAL 2" "ABSL_OPTION_USE_STD_OPTIONAL 0" \
+        --replace "ABSL_OPTION_USE_STD_STRING_VIEW 2" "ABSL_OPTION_USE_STD_STRING_VIEW 0" \
+        --replace "ABSL_OPTION_USE_STD_VARIANT 2" "ABSL_OPTION_USE_STD_VARIANT 0"
+    '';
   };
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
-  ] ++ lib.optionals (cxxStandard != null) [
-    "-DCMAKE_CXX_STANDARD=${cxxStandard}"
+    "-DABSL_PROPAGATE_CXX_STD=ON"
   ];
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 521624737225..6f04fc16f564 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6457,9 +6457,7 @@ with pkgs;
   fcitx5-chinese-addons = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix { };
 
   fcitx5-mozc = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-mozc.nix {
-    abseil-cpp = abseil-cpp.override {
-      cxxStandard = "17";
-    };
+    abseil-cpp = abseil-cpp;
   };
 
   fcitx5-unikey = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-unikey.nix { };
@@ -7290,9 +7288,7 @@ with pkgs;
 
   google-cloud-cpp = callPackage ../development/libraries/google-cloud-cpp {
     openssl = openssl_1_1;
-    abseil-cpp = abseil-cpp.override {
-      cxxStandard = "14";
-    };
+    abseil-cpp = abseil-cpp_202111;
   };
 
   google-java-format = callPackage ../development/tools/google-java-format { };
@@ -18953,10 +18949,7 @@ with pkgs;
   grilo-plugins = callPackage ../development/libraries/grilo-plugins { };
 
   grpc = callPackage ../development/libraries/grpc {
-    # grpc builds with c++14 so abseil must also be built that way
-    abseil-cpp = abseil-cpp_202111.override {
-      cxxStandard = "14";
-    };
+    abseil-cpp = abseil-cpp_202111;
   };
 
   gsettings-qt = libsForQt5.callPackage ../development/libraries/gsettings-qt { };
@@ -35235,7 +35228,6 @@ with pkgs;
     # also be built that way
     abseil-cpp = abseil-cpp.override {
       static = true;
-      cxxStandard = "17";
     };
   };
 
