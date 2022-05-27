From: "Babbaj" <babbaj45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] looking-glass-client: get source from looking-glass.io
Date: Fri, 27 May 2022 17:58:48 +0000
Message-ID: <174984.patch.5de73e45f96d@nixpkgs.nixlore.dev>
In-Reply-To: <174984@nixpkgs.nixlore.dev>
References: <174984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174984/commits/5de73e45f96d35905c409ee97711ad62e4b83e68
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/looking-glass-obs.nix  |  4 ++-
 .../looking-glass-client/default.nix          | 31 ++++++++++++-------
 pkgs/os-specific/linux/kvmfr/default.nix      |  6 +++-
 3 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix b/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
index 1dbfef2a8649..e15b270aca33 100644
--- a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
+++ b/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
@@ -7,7 +7,9 @@ stdenv.mkDerivation {
 
   src = looking-glass-client.src;
 
-  sourceRoot = "source/obs";
+  setSourceRoot = ''
+    export sourceRoot=$(realpath */obs)
+  '';
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio libbfd SDL2 ];
diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index 60db5708922f..5038f9188604 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, makeDesktopItem, cmake, pkg-config
+{ stdenv, lib, fetchurl, makeDesktopItem, cmake, pkg-config
 , freefont_ttf, spice-protocol, nettle, libbfd, fontconfig, libffi, expat
 , libxkbcommon, libGL, libXext, libXrandr, libXi, libXScrnSaver, libXinerama
 , libXcursor, libXpresent, wayland, wayland-protocols
@@ -18,15 +18,16 @@ stdenv.mkDerivation rec {
   pname = "looking-glass-client";
   version = "B5.0.1";
 
-  src = fetchFromGitHub {
-    owner = "gnif";
-    repo = "LookingGlass";
-    rev = version;
-    sha256 = "sha256-UzZQU5SzJ2mo9QBweQB0VJSnKfzgTG5QaKpIQN/6LCE=";
-    fetchSubmodules = true;
+  src = fetchurl {
+    url = "https://looking-glass.io/artifact/${version}/source";
+    sha256 = "sha256-9gVoWkNV67zeBotC5q19QFISEOuPa5XMyioiS/qJNt0=";
+    name = "looking-glass-${version}-source.tar.gz";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
   buildInputs = [
     libGL
@@ -51,15 +52,21 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DOPTIMIZE_FOR_NATIVE=OFF" ];
 
-  postUnpack = ''
-    echo ${src.rev} > source/VERSION
-    export sourceRoot="source/client"
+  setSourceRoot = ''
+    export sourceRoot=$(realpath */client)
+  '';
+
+  preConfigure = ''
+    if [[ ! -f ../VERSION ]]; then
+      echo 'Missing VERSION file'
+      exit 1
+    fi
   '';
 
   postInstall = ''
     mkdir -p $out/share/pixmaps
     ln -s ${desktopItem}/share/applications $out/share/
-    cp $src/resources/lg-logo.png $out/share/pixmaps
+    cp ../../resources/lg-logo.png $out/share/pixmaps
   '';
 
   meta = with lib; {
diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
index 4bb20a9b62ae..f284f6b6ef4e 100644
--- a/pkgs/os-specific/linux/kvmfr/default.nix
+++ b/pkgs/os-specific/linux/kvmfr/default.nix
@@ -5,7 +5,11 @@ stdenv.mkDerivation rec {
   version = looking-glass-client.version;
 
   src = looking-glass-client.src;
-  sourceRoot = "source/module";
+
+  setSourceRoot = ''
+    export sourceRoot=$(realpath */module)
+  '';
+
   hardeningDisable = [ "pic" "format" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
