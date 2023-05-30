From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6.qtbase: fix build after Darwin stdenv bump
Date: Tue, 30 May 2023 00:10:57 +0000
Message-ID: <234900.patch.6ecffa5c6140@nixpkgs.nixlore.dev>
In-Reply-To: <234900@nixpkgs.nixlore.dev>
References: <234900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234900/commits/6ecffa5c61409f91af6f4ed227489a13adb2e549
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the Darwin stdenv is updated to LLVM 15+, it will switch to
cctools-llvm. The ranlib it provides does not require
`-no_warning_for_no_symbols` or support `-s`.
---
 pkgs/development/libraries/qt-6/default.nix   |  3 +++
 .../0008-qtbase-cctools-llvm-ranlib.patch     | 25 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/patches/0008-qtbase-cctools-llvm-ranlib.patch

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 0f164fb3ce02..8586dd64b2e9 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -48,6 +48,9 @@ let
           ./patches/0005-qtbase-deal-with-a-font-face-at-index-0-as-Regular-f.patch
           ./patches/0006-qtbase-qt-cmake-always-use-cmake-from-path.patch
           ./patches/0007-qtbase-find-qt-tools-in-QTTOOLSPATH.patch
+        ] ++ lib.optionals (stdenv.isDarwin && lib.hasPrefix "cctools-llvm" (lib.getName darwin.cctools)) [
+          # When the Darwin stdenv uses llvm-ranlib, it does not support/need -no_warning_for_no_symbols
+          ./patches/0008-qtbase-cctools-llvm-ranlib.patch
         ];
       };
       env = callPackage ./qt-env.nix { };
diff --git a/pkgs/development/libraries/qt-6/patches/0008-qtbase-cctools-llvm-ranlib.patch b/pkgs/development/libraries/qt-6/patches/0008-qtbase-cctools-llvm-ranlib.patch
new file mode 100644
index 000000000000..64c213b675a8
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patches/0008-qtbase-cctools-llvm-ranlib.patch
@@ -0,0 +1,25 @@
+diff --git a/cmake/QtBuild.cmake b/cmake/QtBuild.cmake
+index 1469abf176..b57dbc49e8 100644
+--- a/cmake/QtBuild.cmake
++++ b/cmake/QtBuild.cmake
+@@ -431,7 +431,7 @@ if(CMAKE_HOST_APPLE AND APPLE)
+         # We have to tell 'ar' to not run ranlib by itself, by passing the 'S' option
+         set(CMAKE_${lang}_ARCHIVE_CREATE "<CMAKE_AR> qcS <TARGET> <LINK_FLAGS> <OBJECTS>")
+         set(CMAKE_${lang}_ARCHIVE_APPEND "<CMAKE_AR> qS <TARGET> <LINK_FLAGS> <OBJECTS>")
+-        set(CMAKE_${lang}_ARCHIVE_FINISH "<CMAKE_RANLIB> -no_warning_for_no_symbols <TARGET>")
++        set(CMAKE_${lang}_ARCHIVE_FINISH "<CMAKE_RANLIB> <TARGET>")
+     endforeach()
+ endif()
+ 
+diff --git a/mkspecs/features/mac/no_warn_empty_obj_files.prf b/mkspecs/features/mac/no_warn_empty_obj_files.prf
+index 598938ab12..7d75fa566d 100644
+--- a/mkspecs/features/mac/no_warn_empty_obj_files.prf
++++ b/mkspecs/features/mac/no_warn_empty_obj_files.prf
+@@ -1,7 +1,2 @@
+-# Prevent warnings about object files without any symbols. This is a common
+-# thing in Qt as we tend to build files unconditionally, and then use ifdefs
+-# to compile out parts that are not relevant.
+-QMAKE_RANLIB += -no_warning_for_no_symbols
+-
+ # We have to tell 'ar' to not run ranlib by itself
+ QMAKE_AR += -S
