From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libphonenumber: 8.12.37 -> 8.12.51
Date: Sat, 16 Jul 2022 02:40:55 +0000
Message-ID: <181676.patch.4a16e471ef5a@nixpkgs.nixlore.dev>
In-Reply-To: <181676@nixpkgs.nixlore.dev>
References: <181676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181676/commits/4a16e471ef5a1b4c11c95995805e9299ddf26ddb
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-mobile/plasma-dialer.nix           |  2 -
 pkgs/applications/plasma-mobile/spacebar.nix  |  2 -
 .../libphonenumber/cmake-abseil.patch         | 47 +++++++++++++++++++
 .../libraries/libphonenumber/default.nix      | 40 ++++++++++++----
 pkgs/tools/text/pn/default.nix                |  4 +-
 5 files changed, 81 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/libraries/libphonenumber/cmake-abseil.patch

diff --git a/pkgs/applications/plasma-mobile/plasma-dialer.nix b/pkgs/applications/plasma-mobile/plasma-dialer.nix
index 1a30977aba9d..8c4f2c3af530 100644
--- a/pkgs/applications/plasma-mobile/plasma-dialer.nix
+++ b/pkgs/applications/plasma-mobile/plasma-dialer.nix
@@ -14,7 +14,6 @@
 , kpeople
 , libphonenumber
 , modemmanager-qt
-, protobuf
 , qtfeedback
 , qtmpris
 , qtquickcontrols2
@@ -39,7 +38,6 @@ mkDerivation rec {
     kpeople
     libphonenumber
     modemmanager-qt
-    protobuf # Needed by libphonenumber
     qtfeedback
     qtmpris
     qtquickcontrols2
diff --git a/pkgs/applications/plasma-mobile/spacebar.nix b/pkgs/applications/plasma-mobile/spacebar.nix
index 24e2f6f4715b..9f731c0228c7 100644
--- a/pkgs/applications/plasma-mobile/spacebar.nix
+++ b/pkgs/applications/plasma-mobile/spacebar.nix
@@ -12,7 +12,6 @@
 , libphonenumber
 , libqofono
 , modemmanager-qt
-, protobuf
 , qcoro
 , qtquickcontrols2
 }:
@@ -33,7 +32,6 @@ mkDerivation rec {
     kpeople
     libphonenumber
     modemmanager-qt
-    protobuf # Needed by libphonenumber
     qcoro
     qtquickcontrols2
   ];
diff --git a/pkgs/development/libraries/libphonenumber/cmake-abseil.patch b/pkgs/development/libraries/libphonenumber/cmake-abseil.patch
new file mode 100644
index 000000000000..bab6b1aa5e5a
--- /dev/null
+++ b/pkgs/development/libraries/libphonenumber/cmake-abseil.patch
@@ -0,0 +1,47 @@
+diff --git i/cpp/CMakeLists.txt w/cpp/CMakeLists.txt
+index 57261a63..27755707 100644
+--- i/cpp/CMakeLists.txt
++++ w/cpp/CMakeLists.txt
+@@ -126,6 +126,8 @@ if (${USE_BOOST} STREQUAL "OFF" AND ${USE_STDMUTEX} STREQUAL "OFF")
+   find_package (Threads)
+ endif()
+ 
++find_package (absl REQUIRED)
++
+ find_or_build_gtest ()
+ 
+ if (${USE_RE2} STREQUAL "ON")
+diff --git i/tools/cpp/CMakeLists.txt w/tools/cpp/CMakeLists.txt
+index b0941656..c4dc4b20 100644
+--- i/tools/cpp/CMakeLists.txt
++++ w/tools/cpp/CMakeLists.txt
+@@ -26,29 +26,10 @@ project (generate_geocoding_data)
+ # Helper functions dealing with finding libraries and programs this library
+ # depends on.
+ include (gtest.cmake)
+-include (FetchContent)
+-
+-# Downloading the abseil sources.
+-FetchContent_Declare(
+-    abseil-cpp
+-    GIT_REPOSITORY  https://github.com/abseil/abseil-cpp.git
+-    GIT_TAG         origin/master
+-)
+-
+-# Building the abseil binaries
+-FetchContent_GetProperties(abseil-cpp)
+-if (NOT abseil-cpp_POPULATED)
+-    FetchContent_Populate(abseil-cpp)
+-endif ()
+-
+-if (NOT abseil-cpp_POPULATED)
+-   message (FATAL_ERROR "Could not build abseil-cpp binaries.")
+-endif ()
+ 
+ # Safeguarding against any potential link errors as mentioned in
+ # https://github.com/abseil/abseil-cpp/issues/225
+ set(CMAKE_POSITION_INDEPENDENT_CODE TRUE)
+-add_subdirectory(${abseil-cpp_SOURCE_DIR} ${abseil-cpp_BINARY_DIR})
+ 
+ find_or_build_gtest ()
+ set (
diff --git a/pkgs/development/libraries/libphonenumber/default.nix b/pkgs/development/libraries/libphonenumber/default.nix
index b19eee6ccf88..4505b622c692 100644
--- a/pkgs/development/libraries/libphonenumber/default.nix
+++ b/pkgs/development/libraries/libphonenumber/default.nix
@@ -1,31 +1,55 @@
-{ lib, stdenv, fetchFromGitHub, cmake, gtest, boost, pkg-config, protobuf, icu, Foundation }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, git
+, gtest
+, abseil-cpp
+, boost
+, protobuf
+, Foundation
+, icu
+}:
 
 stdenv.mkDerivation rec {
   pname = "phonenumber";
-  version = "8.12.37";
+  version = "8.12.51";
 
   src = fetchFromGitHub {
-    owner = "googlei18n";
+    owner = "google";
     repo = "libphonenumber";
     rev = "v${version}";
-    sha256 = "sha256-xLxadSxVY3DjFDQrqj3BuOvdMaKdFSLjocfzovJCBB0=";
+    hash = "sha256-b03GYBepvQBcTJDg+HsOKbykHpQ8hpHGL5pbeX5jnms=";
   };
 
+  patches = [
+    ./cmake-abseil.patch
+  ];
+
   nativeBuildInputs = [
     cmake
-    gtest
     pkg-config
+    gtest
   ];
 
   buildInputs = [
     boost
-    protobuf
+  ] ++ lib.optionals stdenv.isDarwin [
+    Foundation
+  ];
+
+  propagatedBuildInputs = [
+    abseil-cpp
     icu
-  ] ++ lib.optional stdenv.isDarwin Foundation;
+    protobuf
+  ];
 
   cmakeDir = "../cpp";
 
-  checkPhase = "./libphonenumber_test";
+  doCheck = true;
+
+  checkTarget = "tests";
 
   meta = with lib; {
     description = "Google's i18n library for parsing and using phone numbers";
diff --git a/pkgs/tools/text/pn/default.nix b/pkgs/tools/text/pn/default.nix
index d77b36651d62..530336679172 100644
--- a/pkgs/tools/text/pn/default.nix
+++ b/pkgs/tools/text/pn/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libphonenumber, icu, protobuf }:
+{ lib, stdenv, fetchFromGitHub, cmake, libphonenumber }:
 
 stdenv.mkDerivation rec {
   pname = "pn";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ libphonenumber icu protobuf ];
+  buildInputs = [ libphonenumber ];
 
   meta = with lib; {
     description = "A libphonenumber command-line wrapper";
