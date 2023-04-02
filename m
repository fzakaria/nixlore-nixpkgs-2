From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yuzu: refactor (don't use externals)
Date: Sun, 02 Apr 2023 10:16:08 +0000
Message-ID: <224348.patch.4c92cb46e68f@nixpkgs.nixlore.dev>
In-Reply-To: <224348@nixpkgs.nixlore.dev>
References: <224348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224348/commits/4c92cb46e68f86d360f5f1607e10a331ad6a1d97
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/default.nix  | 17 ++++---
 pkgs/applications/emulators/yuzu/generic.nix  | 48 +++++++++++------
 .../compilers/dynarmic/default.nix            | 51 +++++++++++++++++++
 pkgs/development/compilers/xbyak/default.nix  | 30 +++++++++++
 .../development/libraries/httplib/default.nix | 32 ++++++++----
 pkgs/top-level/all-packages.nix               |  8 ++-
 6 files changed, 150 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/development/compilers/dynarmic/default.nix
 create mode 100644 pkgs/development/compilers/xbyak/default.nix

diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
index 414db8e1667b..5ee6d85518df 100644
--- a/pkgs/applications/emulators/yuzu/default.nix
+++ b/pkgs/applications/emulators/yuzu/default.nix
@@ -1,5 +1,5 @@
 { branch ? "mainline"
-, libsForQt5
+, qt6Packages
 , fetchFromGitHub
 , fetchurl
 }:
@@ -12,8 +12,9 @@ let
     url = "https://raw.githubusercontent.com/flathub/org.yuzu_emu.yuzu/43eab3333a82fe54916afa7f418161bdf751a5ad/compatibility_list.json";
     sha256 = "sha256-AVL7wEqEnjfTVxfF8Nd2Cm7cD9WvFGjk9kAlx4f6usE=";
   };
-in {
-  mainline = libsForQt5.callPackage ./generic.nix rec {
+in
+{
+  mainline = qt6Packages.callPackage ./generic.nix rec {
     pname = "yuzu-mainline";
     version = "1390";
 
@@ -21,22 +22,22 @@ in {
       owner = "yuzu-emu";
       repo = "yuzu-mainline";
       rev = "mainline-0-${version}";
-      sha256 = "sha256-XsB5jGRGRNkmuTqTqwWy8k+iEISP39sXBuHj/Oe5YS8=";
-      fetchSubmodules = true;
+      sha256 = "sha256-Qfc4d66PVyiGn8UsKoMWX+4eyjjeTotO1KjrMlUbXws=";
+      #fetchSubmodules = true;
     };
 
     inherit branch compat-list;
   };
 
-  early-access = libsForQt5.callPackage ./generic.nix rec {
+  early-access = qt6Packages.callPackage ./generic.nix rec {
     pname = "yuzu-ea";
-    version = "3493";
+    version = "3492";
 
     src = fetchFromGitHub {
       owner = "pineappleEA";
       repo = "pineapple-src";
       rev = "EA-${version}";
-      sha256 = "sha256-gELa/Q/A5H8UrBFEBr3btxinD9VdST0+FDFY0WlVl1U=";
+      sha256 = "sha256-ZKDo7+S30oMbkWrnWUssrdGPej0LAcIsUoSyCwT8aIY=";
       fetchSubmodules = true;
     };
 
diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
index 813971f0d34f..99a961c76112 100644
--- a/pkgs/applications/emulators/yuzu/generic.nix
+++ b/pkgs/applications/emulators/yuzu/generic.nix
@@ -40,6 +40,16 @@
 , vulkan-loader
 , zlib
 , zstd
+, discord-rpc
+, enet
+, inih
+, llvm
+, shaderc
+, httplib
+, openssl
+, cubeb
+, xbyak
+, dynarmic
 }:
 
 stdenv.mkDerivation rec {
@@ -80,10 +90,19 @@ stdenv.mkDerivation rec {
     zlib
     zstd
     vulkan-headers
+    vulkan-loader
+    discord-rpc
+    enet
+    inih
+    llvm
+    shaderc
+    httplib
+    openssl
+    cubeb
+    xbyak
+    dynarmic
   ];
 
-  doCheck = true;
-
   # This changes `ir/opt` to `ir/var/empty` in `externals/dynarmic/src/dynarmic/CMakeLists.txt`
   # making the build fail, as that path does not exist
   dontFixCmake = true;
@@ -101,6 +120,7 @@ stdenv.mkDerivation rec {
     "-DYUZU_USE_EXTERNAL_VULKAN_HEADERS=OFF"
 
     "-DENABLE_QT_TRANSLATION=ON"
+    "-DENABLE_QT6=ON"
     "-DYUZU_USE_QT_WEB_ENGINE=ON"
     "-DUSE_DISCORD_PRESENCE=ON"
 
@@ -109,13 +129,6 @@ stdenv.mkDerivation rec {
     "-DENABLE_COMPATIBILITY_LIST_DOWNLOAD=OFF" # We provide this deterministically
   ];
 
-  qtWrapperArgs = [
-    # Fixes vulkan detection
-    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
-    # Without yuzu doesnt start on wayland. See https://github.com/yuzu-emu/yuzu/issues/6088
-    "--set QT_QPA_PLATFORM xcb"
-  ];
-
   preConfigure = ''
     # This prevents a check for submodule directories.
     rm -f .gitmodules
@@ -132,12 +145,13 @@ stdenv.mkDerivation rec {
     ln -sf ${compat-list} ./dist/compatibility_list/compatibility_list.json
   '';
 
-  passthru.updateScript = runCommandLocal "yuzu-${branch}-updateScript" {
-    script = substituteAll {
-      src = ./update.sh;
-      inherit branch;
-    };
-  } "install -Dm755 $script $out";
+  passthru.updateScript = runCommandLocal "yuzu-${branch}-updateScript"
+    {
+      script = substituteAll {
+        src = ./update.sh;
+        inherit branch;
+      };
+    } "install -Dm755 $script $out";
 
   meta = with lib; {
     homepage = "https://yuzu-emu.org";
@@ -153,7 +167,9 @@ stdenv.mkDerivation rec {
     license = with licenses; [
       gpl3Plus
       # Icons
-      asl20 mit cc0
+      asl20
+      mit
+      cc0
     ];
     maintainers = with maintainers; [
       ashley
diff --git a/pkgs/development/compilers/dynarmic/default.nix b/pkgs/development/compilers/dynarmic/default.nix
new file mode 100644
index 000000000000..e89fc13ba4f0
--- /dev/null
+++ b/pkgs/development/compilers/dynarmic/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, boost
+, pkg-config
+, xbyak
+, zydis
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dynarmic";
+  version = "6.4.6";
+
+  src = fetchFromGitHub {
+    owner = "merryhime";
+    repo = "dynarmic";
+    rev = version;
+    hash = "sha256-DIcyI0Sqw+J3Dhqk4MugIXsSZmSS0PaGjSqIfmVuQXc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    xbyak
+    zydis
+  ];
+
+  cmakeFlags = [
+    "-DDYNARMIC_WARNINGS_AS_ERRORS=OFF"
+    "-DDYNARMIC_USE_BUNDLED_EXTERNALS=OFF"
+  ];
+
+  # We want to provide the dependencies ourselves.
+  prePatch = ''
+    rm -rf externals/*
+    sed -i '/add_subdirectory(externals)/d' CMakeLists.txt
+  '';
+  dontFixCmake = true;
+
+  meta = with lib; {
+    description = "An ARM dynamic recompiler";
+    homepage = "https://github.com/merryhime/dynarmic";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/development/compilers/xbyak/default.nix b/pkgs/development/compilers/xbyak/default.nix
new file mode 100644
index 000000000000..08b338a78dc5
--- /dev/null
+++ b/pkgs/development/compilers/xbyak/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, meson
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xbyak";
+  version = "6.69.1";
+
+  src = fetchFromGitHub {
+    owner = "herumi";
+    repo = "xbyak";
+    rev = "v${version}";
+    hash = "sha256-yMArB0MmIvdqctr2bstKzREDvb7OnGXGMSCiGaQ3SmY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    meson
+  ];
+
+  meta = with lib; {
+    description = "A JIT assembler for x86(IA-32)/x64(AMD64, x86-64) MMX/SSE/SSE2/SSE3/SSSE3/SSE4/FPU/AVX/AVX2/AVX-512 by C++ header";
+    homepage = "https://github.com/herumi/xbyak";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/development/libraries/httplib/default.nix b/pkgs/development/libraries/httplib/default.nix
index e18808b753d6..75c67c703963 100644
--- a/pkgs/development/libraries/httplib/default.nix
+++ b/pkgs/development/libraries/httplib/default.nix
@@ -1,26 +1,38 @@
 { lib
-, stdenvNoCC
+, stdenv
 , fetchFromGitHub
+, meson
+, cmake
+, pkg-config
+, openssl
+, zlib
+, brotli
+, ninja
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "httplib";
-  version = "0.12.1";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "yhirose";
     repo = "cpp-httplib";
     rev = "v${version}";
-    hash = "sha256-F0MXuScZP2kmyCWv+DVXOB9rRk2T7hMgum7Zbs8X7QI=";
+    hash = "sha256-mpHw9fzGpYz04rgnfG/qTNrXIf6q+vFfIsjb56kJsLg=";
   };
 
-  # Header-only library.
-  dontBuild = true;
+  nativeBuildInputs = [
+    meson
+    cmake
+    pkg-config
+    ninja
+  ];
 
-  installPhase = ''
-    mkdir -p "$out/include"
-    cp -r httplib.h "$out/include"
-  '';
+  buildInputs = [
+    openssl
+    zlib
+    brotli
+  ];
 
   meta = with lib; {
     description = "A C++ header-only HTTP/HTTPS server and client library";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c248e8219771..096d020c5c3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2402,12 +2402,12 @@ with pkgs;
 
   yuzu-mainline = import ../applications/emulators/yuzu {
     branch = "mainline";
-    inherit libsForQt5 fetchFromGitHub fetchurl;
+    inherit qt6Packages fetchFromGitHub fetchurl;
   };
 
   yuzu-early-access = import ../applications/emulators/yuzu {
     branch = "early-access";
-    inherit libsForQt5 fetchFromGitHub fetchurl;
+    inherit qt6Packages fetchFromGitHub fetchurl;
   };
 
   ### APPLICATIONS/EMULATORS/COMMANDERX16
@@ -4591,6 +4591,8 @@ with pkgs;
 
   dynamic-wallpaper = callPackage ../tools/graphics/dynamic-wallpaper { };
 
+  dynarmic = callPackage ../development/compilers/dynarmic{ };
+
   dyncall = callPackage ../development/libraries/dyncall { };
 
   dyndnsc = callPackage ../applications/networking/dyndns/dyndnsc { };
@@ -34658,6 +34660,8 @@ with pkgs;
 
   xborders = callPackage ../tools/X11/xborders { };
 
+  xbyak = callPackage ../development/compilers/xbyak { };
+
   xxh = callPackage ../tools/networking/xxh { };
 
   kodiPackages = recurseIntoAttrs (kodi.packages);
