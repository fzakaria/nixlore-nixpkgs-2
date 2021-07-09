From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: nheko with Matrix Spaces support
Date: Fri, 09 Jul 2021 04:38:27 +0000
Message-ID: <129715.patch.27e470bf7d99@nixpkgs.nixlore.dev>
In-Reply-To: <129715@nixpkgs.nixlore.dev>
References: <129715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129715/commits/27e470bf7d99a3422c7b22ea41a9687beb2f0f7d
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/nheko/default.nix      | 25 +++++++--
 pkgs/development/libraries/coeurl/default.nix | 54 +++++++++++++++++++
 .../libraries/mtxclient/default.nix           | 15 ++++--
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 90 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/coeurl/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index b097864af431..3b02a2b14723 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -4,6 +4,7 @@
 , fetchpatch
 , cmake
 , cmark
+, coeurl
 , lmdb
 , lmdbxx
 , libsecret
@@ -25,17 +26,23 @@
 , voipSupport ? true
 , gst_all_1
 , libnice
+, libevent
+, curl
+, xorg
+, pcre
+, libunwind
+, elfutils
 }:
 
 mkDerivation rec {
   pname = "nheko";
-  version = "0.8.2";
+  version = "0.8.2-git";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "nheko";
-    rev = "v${version}";
-    sha256 = "sha256-w4l91/W6F1FL+Q37qWSjYRHv4vad/10fxdKwfNeEwgw=";
+    rev = "f5d3804476f8450f96eb54868dab8ea91c9b0930";
+    sha256 = "0irb8ccbc868mh7k244d5almhasqs21945brdbcvy2slbqj4k8dp";
   };
 
   nativeBuildInputs = [
@@ -45,10 +52,17 @@ mkDerivation rec {
   ];
 
   buildInputs = [
+    xorg.libXdmcp
+    pcre
+    libunwind
+    elfutils # for libdw
     nlohmann_json
     mtxclient
     olm
     boost17x
+    coeurl
+    curl
+    libevent
     libsecret
     lmdb
     spdlog
@@ -69,8 +83,13 @@ mkDerivation rec {
       libnice
     ]);
 
+  preConfigure = ''
+    substituteInPlace CMakeLists.txt --replace "# Fixup bundled keychain include dirs" "find_package(Boost COMPONENTS iostreams system  thread REQUIRED)"
+  '';
+
   cmakeFlags = [
     "-DCOMPILE_QML=ON" # see https://github.com/Nheko-Reborn/nheko/issues/389
+    "-DBUILD_SHARED_LIBS=OFF"
   ];
 
   preFixup = lib.optionalString voipSupport ''
diff --git a/pkgs/development/libraries/coeurl/default.nix b/pkgs/development/libraries/coeurl/default.nix
new file mode 100644
index 000000000000..6bfbd3e4743d
--- /dev/null
+++ b/pkgs/development/libraries/coeurl/default.nix
@@ -0,0 +1,54 @@
+{ cmake
+, curl
+, fetchFromGitLab
+, lib
+, libevent
+, meson
+, ninja
+, pkg-config
+, spdlog
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "coeurl";
+  version = "git";
+
+  src = fetchFromGitLab {
+    domain = "nheko.im";
+    owner = "nheko-reborn";
+    repo = "coeurl";
+    rev = "e9010d1ce14e7163d1cb5407ed27b23303781796";
+    sha256 = "1as81hmfjhnk1ghqwv815hg9wi0x177v4sghkrmczrd34sfxjhq4";
+  };
+
+  nativeBuildInputs = [
+    # cmake
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    libevent
+    spdlog
+  ];
+
+  # postBuild = ''
+  #   find .
+  #   exit 1
+  # '';
+
+  # cmakeFlags = [
+  # ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A simple async wrapper around CURL for C++";
+    homepage = "https://nheko.im/nheko-reborn/coeurl";
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
index 05950bc68654..b480617b6548 100644
--- a/pkgs/development/libraries/mtxclient/default.nix
+++ b/pkgs/development/libraries/mtxclient/default.nix
@@ -2,25 +2,30 @@
 , fetchFromGitHub
 , fetchpatch
 , cmake
+, libevent
 , pkg-config
 , boost17x
 , openssl
 , olm
 , spdlog
 , nlohmann_json
+, curl
+, coeurl
 }:
 
 stdenv.mkDerivation rec {
   pname = "mtxclient";
-  version = "0.5.1";
+  version = "0.5.1-git";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "mtxclient";
-    rev = "v${version}";
-    sha256 = "sha256-UKroV1p7jYuNzCAFMsuUsYC/C9AZ1D4rhwpwuER39vc=";
+    rev = "0411d176f0d81f8f3eced2fa94e72b4585203a40";
+    sha256 = "154p03k0y4q08ydpqkqs8sxjwk16r2xz9rar84s1y3d6hj497i4z";
   };
 
+  # CXX_FLAGS = "-DSPDLOG_FMT_EXTERNAL";
+
   cmakeFlags = [
     # Network requiring tests can't be disabled individually:
     # https://github.com/Nheko-Reborn/mtxclient/issues/22
@@ -30,6 +35,7 @@ stdenv.mkDerivation rec {
     # Can be removed once either https://github.com/NixOS/nixpkgs/pull/85254 or
     # https://github.com/NixOS/nixpkgs/pull/73940 are merged
     "-DBoost_NO_BOOST_CMAKE=TRUE"
+    "-DCMAKE_CXX_FLAGS=-DSPDLOG_FMT_EXTERNAL" # HACK: Overwrites all other CXX_FLAGS!
   ];
 
   nativeBuildInputs = [
@@ -37,6 +43,9 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
   buildInputs = [
+    curl
+    coeurl
+    libevent
     spdlog
     boost17x
     openssl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e5cd93bc2e3..afdfc718cb97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14425,6 +14425,8 @@ in
 
   cmrt = callPackage ../development/libraries/cmrt { };
 
+  coeurl = callPackage ../development/libraries/coeurl { };
+
   cogl = callPackage ../development/libraries/cogl { };
 
   coin3d = callPackage ../development/libraries/coin3d { };
