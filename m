From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s25rttr: init at 0.9.5
Date: Sat, 02 Apr 2022 20:20:40 +0000
Message-ID: <166966.patch.267577d069b0@nixpkgs.nixlore.dev>
In-Reply-To: <166966@nixpkgs.nixlore.dev>
References: <166966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166966/commits/267577d069b0607cc4a4bff35fad52b08c4f5272
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../s25rttr/cmake_file_placeholder.patch      | 34 +++++++++
 pkgs/games/s25rttr/default.nix                | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/games/s25rttr/cmake_file_placeholder.patch
 create mode 100644 pkgs/games/s25rttr/default.nix

diff --git a/pkgs/games/s25rttr/cmake_file_placeholder.patch b/pkgs/games/s25rttr/cmake_file_placeholder.patch
new file mode 100644
index 000000000000..16699952b763
--- /dev/null
+++ b/pkgs/games/s25rttr/cmake_file_placeholder.patch
@@ -0,0 +1,34 @@
+From fad6d134f6174048353a56fedc5cbec7b8c163a5 Mon Sep 17 00:00:00 2001
+From: Shawn8901 <shawn8901@googlemail.com>
+Date: Wed, 30 Mar 2022 19:38:28 +0200
+Subject: [PATCH] Added a cmake option control if a placeholder file should be
+ witten install phase
+
+This option enables the possibility for a package maintainer to let RTTR_GAMEDIR to a place
+which is not in control of the packaging system. Thats needed when RTTR_GAMEDIR should point
+to a directory which is not the package, but the packaging system prevents writes on package build time.
+
+As the usecase is special for some packaging systems and not indended for daily use its marked as advanced option.
+---
+ CMakeLists.txt | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4562487ef..688d873bb 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -384,7 +384,11 @@ if(NOT WIN32)
+ endif()
+ 
+ # Placeholder for S2 installation
+-install(FILES "${RTTR_S2_PLACEHOLDER_PATH}" DESTINATION "${RTTR_GAMEDIR}")
++option(RTTR_INSTALL_PLACEHOLDER "Install a placeholder file to the location the S2 game files should be copied to." ON)
++mark_as_advanced(RTTR_INSTALL_PLACEHOLDER)
++if(RTTR_INSTALL_PLACEHOLDER)
++    install(FILES "${RTTR_S2_PLACEHOLDER_PATH}" DESTINATION "${RTTR_GAMEDIR}")
++endif()
+ 
+ ################################################################################
+ # Postbuild
+-- 
+2.35.1
diff --git a/pkgs/games/s25rttr/default.nix b/pkgs/games/s25rttr/default.nix
new file mode 100644
index 000000000000..c2decdca3cb6
--- /dev/null
+++ b/pkgs/games/s25rttr/default.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, git
+, cmake
+, pkg-config
+, boost
+, bzip2
+, curl
+, gettext
+, libiconv
+, miniupnpc
+, SDL2
+, SDL2_mixer
+, libsamplerate
+}:
+
+stdenv.mkDerivation rec {
+  pname = "s25rttr";
+  version = "0.9.5";
+
+  message = ''
+    Copy the S2 folder of the Settler 2 Gold Edition to /var/lib/s25rttr/S2/".
+  '';
+
+  src = fetchFromGitHub {
+    owner = "Return-To-The-Roots";
+    repo = "s25client";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    leaveDotGit = true;
+    sha256 = "sha256-+89F6LtY6nEJEgVM1R5qiPhG6CLEKymowzEowuLCfUM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    git
+    boost
+    bzip2
+    curl
+    gettext
+    libiconv
+    miniupnpc
+    SDL2
+    SDL2_mixer
+    libsamplerate
+  ];
+
+  patches = [ ./cmake_file_placeholder.patch ];
+
+  cmakeBuildType = "Release";
+
+  cmakeFlags = [
+    "-DRTTR_VERSION=${version}"
+    "-DRTTR_USE_SYSTEM_LIBS=ON"
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DRTTR_INSTALL_PLACEHOLDER=OFF"
+    "-DRTTR_GAMEDIR=/var/lib/s25rttr/S2/"
+  ];
+
+  meta = with lib; {
+    description = "Return To The Roots (Settlers II(R) Clone)";
+    homepage = "https://www.rttr.info/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ shawn8901 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 539761165cb3..80aab2f442f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31625,6 +31625,12 @@ with pkgs;
 
   rrootage = callPackage ../games/rrootage { };
 
+  s25rttr = callPackage ../games/s25rttr {
+    SDL2 = SDL2.override {
+      withStatic = true;
+    };
+  };
+
   space-cadet-pinball = callPackage ../games/space-cadet-pinball {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
