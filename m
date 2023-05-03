From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kemai: init at 0.9.2
Date: Wed, 03 May 2023 13:43:08 +0000
Message-ID: <229676.patch.f6b492d48a86@nixpkgs.nixlore.dev>
In-Reply-To: <229676@nixpkgs.nixlore.dev>
References: <229676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229676/commits/f6b492d48a86e0e8eb11b7cf9b6f8c8690fa55ed
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 .../misc/kemai/000-cmake-disable-conan.diff   | 38 ++++++++++++++
 pkgs/applications/misc/kemai/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/applications/misc/kemai/000-cmake-disable-conan.diff
 create mode 100644 pkgs/applications/misc/kemai/default.nix

diff --git a/pkgs/applications/misc/kemai/000-cmake-disable-conan.diff b/pkgs/applications/misc/kemai/000-cmake-disable-conan.diff
new file mode 100644
index 000000000000..3a438e2519a1
--- /dev/null
+++ b/pkgs/applications/misc/kemai/000-cmake-disable-conan.diff
@@ -0,0 +1,38 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ce78a9d..3cd51e0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -8,18 +8,21 @@ list(APPEND CMAKE_PREFIX_PATH ${CMAKE_BINARY_DIR})
+ # Common configuration
+ set(CMAKE_CXX_STANDARD 20)
+ set(CMAKE_CXX_STANDARD_REQUIRED ON)
+-
+-# Setup Conan
+-if(NOT EXISTS "${CMAKE_BINARY_DIR}/conan.cmake")
+-    message(STATUS "Downloading conan.cmake from https://github.com/conan-io/cmake-conan")
+-    file(DOWNLOAD "https://raw.githubusercontent.com/conan-io/cmake-conan/0.18.1/conan.cmake"
+-            "${CMAKE_BINARY_DIR}/conan.cmake"
+-            TLS_VERIFY ON)
+-endif()
+-include(${CMAKE_BINARY_DIR}/conan.cmake)
+-
+-conan_cmake_autodetect(settings)
+-conan_cmake_install(PATH_OR_REFERENCE ${CMAKE_SOURCE_DIR} BUILD missing SETTINGS ${settings})
++set(USE_CONAN ON CACHE BOOL "Use conan for dependency managment")
++
++if(USE_CONAN)
++    # Setup Conan
++    if(NOT EXISTS "${CMAKE_BINARY_DIR}/conan.cmake")
++        message(STATUS "Downloading conan.cmake from https://github.com/conan-io/cmake-conan")
++        file(DOWNLOAD "https://raw.githubusercontent.com/conan-io/cmake-conan/0.18.1/conan.cmake"
++                "${CMAKE_BINARY_DIR}/conan.cmake"
++                TLS_VERIFY ON)
++    endif()
++    include(${CMAKE_BINARY_DIR}/conan.cmake)
++
++    conan_cmake_autodetect(settings)
++    conan_cmake_install(PATH_OR_REFERENCE ${CMAKE_SOURCE_DIR} BUILD missing SETTINGS ${settings})
++endif ()
+ 
+ # Setup Qt
+ set(CMAKE_AUTOMOC ON)
diff --git a/pkgs/applications/misc/kemai/default.nix b/pkgs/applications/misc/kemai/default.nix
new file mode 100644
index 000000000000..1e358299f5fd
--- /dev/null
+++ b/pkgs/applications/misc/kemai/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, magic-enum
+, spdlog
+, qtbase
+, qtconnectivity
+, qttools
+, qtlanguageserver
+, wrapQtAppsHook
+, libXScrnSaver
+, nix-update-script
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kemai";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "AlexandrePTJ";
+    repo = "kemai";
+    rev = version;
+    hash = "sha256-PDjNO2iMPK0J3TSHVZ/DW3W0GkdB8yNZYoTGEd2snac=";
+  };
+
+  buildInputs = [
+    qtbase
+    qtconnectivity
+    qttools
+    qtlanguageserver
+    libXScrnSaver
+    magic-enum
+    spdlog
+  ];
+  cmakeFlags = [ "-DUSE_CONAN=OFF" ];
+  patches = [ ./000-cmake-disable-conan.diff ];
+
+  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Kimai desktop client written in QT6";
+    homepage = "https://github.com/AlexandrePTJ/kemai";
+    license = licenses.mit;
+    maintainers = with maintainers; [ poelzi ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe305d8943c6..f2a0c7821076 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30697,6 +30697,8 @@ with pkgs;
     inherit (qt6) wrapQtAppsHook qtbase qtcharts;
   };
 
+  kemai = qt6Packages.callPackage ../applications/misc/kemai { };
+
   jetbrains = (recurseIntoAttrs (callPackages ../applications/editors/jetbrains {
     vmopts = config.jetbrains.vmopts or null;
     jdk = jetbrains.jdk;
