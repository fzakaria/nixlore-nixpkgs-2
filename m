From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mcpelauncher-client: init at 0.9.0
Date: Tue, 16 May 2023 15:47:09 +0000
Message-ID: <232256.patch.e533151b5be9@nixpkgs.nixlore.dev>
In-Reply-To: <232256@nixpkgs.nixlore.dev>
References: <232256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232256/commits/e533151b5be934c1b72f885b4b243a3a23c50c0e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mcpelauncher/client.nix            | 89 +++++++++++++++++++
 .../mcpelauncher/dont_download_glfw.patch     | 39 ++++++++
 .../dont_download_nlohmann_json.patch         | 21 +++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 151 insertions(+)
 create mode 100644 pkgs/games/mcpelauncher/client.nix
 create mode 100644 pkgs/games/mcpelauncher/dont_download_glfw.patch
 create mode 100644 pkgs/games/mcpelauncher/dont_download_nlohmann_json.patch

diff --git a/pkgs/games/mcpelauncher/client.nix b/pkgs/games/mcpelauncher/client.nix
new file mode 100644
index 000000000000..95ddcf1d5c0b
--- /dev/null
+++ b/pkgs/games/mcpelauncher/client.nix
@@ -0,0 +1,89 @@
+{ lib
+, callPackage
+, clangStdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, wrapQtAppsHook
+, openssl
+, zlib
+, libpng
+, libglvnd
+, xorg
+, libevdev
+, curl
+, qtwebengine
+, pulseaudio
+, qt5
+, glfw
+, withQtWebview ? true
+, withQtErrorWindow ? true
+, withGLFW? false
+}:
+
+let
+  common = callPackage ./common.nix { };
+in
+# gcc doesn't support __has_feature
+clangStdenv.mkDerivation rec {
+  pname = "mcpelauncher-client";
+  version = common.version;
+
+  src = fetchFromGitHub {
+    owner = common.owner;
+    repo = "mcpelauncher-manifest";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-BEl02QL63dJ5VIF50+7BsSrBrhIQWXl/ZedpgGUbrjk=";
+  };
+
+  patches = [
+    ./dont_download_nlohmann_json.patch
+  ] ++ lib.optionals withGLFW [
+    ./dont_download_glfw.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ] ++ lib.optionals (withQtWebview || withQtErrorWindow) [
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    openssl
+    common.nlohmann_json_373
+    zlib
+    libpng
+    libglvnd
+    xorg.libX11
+    libevdev
+    curl
+    pulseaudio
+  ] ++ lib.optionals withQtWebview [
+    qtwebengine
+  ] ++ lib.optionals withGLFW [
+    qt5.qttools
+    glfw
+  ];
+
+  cmakeFlags = [
+    "-DUSE_OWN_CURL=OFF"
+    "-DENABLE_DEV_PATHS=OFF"
+    "-Wno-dev"
+  ] ++ lib.optionals (!withQtWebview) [
+    "-DBUILD_WEBVIEW=OFF"
+    "-DXAL_WEBVIEW_USE_CLI=ON"
+    "-DXAL_WEBVIEW_USE_QT=OFF"
+  ] ++ lib.optionals (!withQtErrorWindow) [
+    "-DENABLE_QT_ERROR_UI=OFF"
+  ] ++ lib.optionals withGLFW [
+    "-DGAMEWINDOW_SYSTEM=GLFW"
+  ];
+
+  meta = with lib; {
+    inherit (common) homepage maintainers platforms;
+    description = "${common.description} - CLI launcher";
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/games/mcpelauncher/dont_download_glfw.patch b/pkgs/games/mcpelauncher/dont_download_glfw.patch
new file mode 100644
index 000000000000..08e81f9fde4d
--- /dev/null
+++ b/pkgs/games/mcpelauncher/dont_download_glfw.patch
@@ -0,0 +1,39 @@
+diff --git a/ext/glfw.cmake b/ext/glfw.cmake
+index 5487f32..feeb89f 100644
+--- a/ext/glfw.cmake
++++ b/ext/glfw.cmake
+@@ -1,18 +1,2 @@
+-include(FetchContent)
+-
+-set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
+-set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
+-set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
+-set(GLFW_INSTALL OFF CACHE BOOL "" FORCE)
+-
+-FetchContent_Declare(
+-        glfw3_ext
+-        URL "https://github.com/minecraft-linux/glfw/archive/fce9121962bc0a21c39e2d6f8e08bad30c566c72.zip"
+-)
+-
+-FetchContent_GetProperties(glfw3_ext)
+-if(NOT glfw3_ext_POPULATED)
+-  FetchContent_Populate(glfw3_ext)
+-  add_subdirectory(${glfw3_ext_SOURCE_DIR} ${glfw3_ext_BINARY_DIR})
+-endif()
+-add_library(glfw3 ALIAS glfw)
+\ No newline at end of file
++add_library(glfw3 INTERFACE IMPORTED)
++#add_library(glfw3 ALIAS glfw)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4a8bbfa..a359a66 100644
+--- a/game-window/CMakeLists.txt
++++ b/game-window/CMakeLists.txt
+@@ -18,4 +18,5 @@ if (GAMEWINDOW_SYSTEM STREQUAL "EGLUT")
+ elseif (GAMEWINDOW_SYSTEM STREQUAL "GLFW")
+     target_sources(gamewindow PRIVATE ${GAMEWINDOW_SOURCES_GLFW})
+     target_link_libraries(gamewindow PUBLIC glfw3)
+-endif()
+\ No newline at end of file
++    target_include_directories(gamewindow PUBLIC glfw3)
++endif()
diff --git a/pkgs/games/mcpelauncher/dont_download_nlohmann_json.patch b/pkgs/games/mcpelauncher/dont_download_nlohmann_json.patch
new file mode 100644
index 000000000000..81b285e8c68f
--- /dev/null
+++ b/pkgs/games/mcpelauncher/dont_download_nlohmann_json.patch
@@ -0,0 +1,21 @@
+diff --git a/ext/json.cmake b/ext/json.cmake
+index 9824519..cd1d85e 100644
+--- a/ext/json.cmake
++++ b/ext/json.cmake
+@@ -1,15 +1 @@
+-include(FetchContent)
+-
+-FetchContent_Declare(
+-        nlohmann_json_ext
+-        URL "https://github.com/nlohmann/json/releases/download/v3.7.3/include.zip"
+-)
+-
+-FetchContent_GetProperties(nlohmann_json_ext)
+-if(NOT nlohmann_json_ext_POPULATED)
+-  FetchContent_Populate(nlohmann_json_ext)
+-endif()
+-
+ add_library(nlohmann_json INTERFACE IMPORTED)
+-add_dependencies(nlohmann_json nlohmann_json_ext)
+-set_property(TARGET nlohmann_json PROPERTY INTERFACE_INCLUDE_DIRECTORIES "${nlohmann_json_ext_SOURCE_DIR}/include")
+\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70efc6ad5f28..df9e95dbe647 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36529,6 +36529,8 @@ with pkgs;
 
   mars = callPackage ../games/mars { };
 
+  mcpelauncher-client = libsForQt5.callPackage ../games/mcpelauncher/client.nix { };
+
   mcpelauncher-ui-qt = libsForQt5.callPackage ../games/mcpelauncher/ui.nix { };
 
   megaglest = callPackage ../games/megaglest { };
