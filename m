From: "materus" <materus@podkos.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] amdgpu-pro-libs: fix formatting
Date: Thu, 04 May 2023 12:08:59 +0000
Message-ID: <229886.patch.a05cc76673dd@nixpkgs.nixlore.dev>
In-Reply-To: <229886@nixpkgs.nixlore.dev>
References: <229886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229886/commits/a05cc76673ddb1cb4c12e9c5ae9fc2d4fe1134b1
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/amdgpu-pro-libs/amf.nix         |  26 ++--
 .../libraries/amdgpu-pro-libs/default.nix     |  34 ++---
 .../libraries/amdgpu-pro-libs/opengl.nix      |  30 ++--
 .../libraries/amdgpu-pro-libs/prefixes.nix    | 143 +++++++++---------
 .../libraries/amdgpu-pro-libs/version.nix     |  20 +--
 pkgs/top-level/all-packages.nix               |   2 +-
 6 files changed, 129 insertions(+), 126 deletions(-)

diff --git a/pkgs/development/libraries/amdgpu-pro-libs/amf.nix b/pkgs/development/libraries/amdgpu-pro-libs/amf.nix
index 2df0a6173f87..e88e217edbaf 100644
--- a/pkgs/development/libraries/amdgpu-pro-libs/amf.nix
+++ b/pkgs/development/libraries/amdgpu-pro-libs/amf.nix
@@ -1,9 +1,9 @@
-{ pkgs, lib, stdenv , libdrm,  dpkg, vulkan-loader, patchelf  }:
+{ pkgs, lib, stdenv, libdrm, dpkg, vulkan-loader, patchelf }:
 
 let
-ver = import ./version.nix {inherit pkgs;};
-suffix = ver.suffix;
-amdbit = ver.amdbit;
+  ver = import ./version.nix { inherit pkgs; };
+  suffix = ver.suffix;
+  amdbit = ver.amdbit;
 in
 stdenv.mkDerivation rec {
   pname = "amdgpu-pro-amf";
@@ -11,23 +11,25 @@ stdenv.mkDerivation rec {
 
 
 
-  src = [(builtins.fetchurl {
+  src = [
+    (builtins.fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/a/amf-amdgpu-pro/amf-amdgpu-pro_${ver.amf}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:038d39lji5n85lg22mbxr7fq3nldwyrslkr5z94hp94g2l8ar5x5";
       name = "amf";
     })
-  (builtins.fetchurl {
+    (builtins.fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/liba/libamdenc-amdgpu-pro/libamdenc-amdgpu-pro_1.0-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:0l0bfd2ayfhn15jk8cf8xnl2lgrcwpmc3c70qw3gf53jxrp5h0zs";
       name = "libamdenc";
-    })];
+    })
+  ];
+
 
-    
   dontPatchELF = true;
   sourceRoot = ".";
   nativeBuildInputs = [
-     dpkg
-     patchelf
+    dpkg
+    patchelf
   ];
   buildInputs = [
     vulkan-loader
@@ -42,7 +44,7 @@ stdenv.mkDerivation rec {
   unpackPhase = ''
     for file in $src; do dpkg -x $file .; done
   '';
-  
+
   installPhase = ''
     mkdir -p $out
     mv opt/amdgpu-pro/lib/x86_64-linux-gnu $out/lib
@@ -54,7 +56,7 @@ stdenv.mkDerivation rec {
     description = "AMD Advanced Multimedia Framework";
     homepage = "https://www.amd.com";
     license = licenses.unfree;
-    platforms = [ "x86_64-linux"];
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ materus ];
   };
 }
diff --git a/pkgs/development/libraries/amdgpu-pro-libs/default.nix b/pkgs/development/libraries/amdgpu-pro-libs/default.nix
index e7d562bed322..39277e420135 100644
--- a/pkgs/development/libraries/amdgpu-pro-libs/default.nix
+++ b/pkgs/development/libraries/amdgpu-pro-libs/default.nix
@@ -1,9 +1,9 @@
-{ pkgs, lib, xorg , stdenv , openssl, libdrm, zlib, dpkg, patchelf }:
+{ pkgs, lib, xorg, stdenv, openssl, libdrm, zlib, dpkg, patchelf }:
 
 let
-ver = import ./version.nix {inherit pkgs;};
-suffix = ver.suffix;
-amdbit = ver.amdbit;
+  ver = import ./version.nix { inherit pkgs; };
+  suffix = ver.suffix;
+  amdbit = ver.amdbit;
 in
 stdenv.mkDerivation rec {
   pname = "amdgpu-pro-vulkan${suffix}";
@@ -11,23 +11,23 @@ stdenv.mkDerivation rec {
 
 
   pkg64 = builtins.fetchurl {
-      url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/v/vulkan-amdgpu-pro/vulkan-amdgpu-pro_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
-      sha256 = "sha256:02kavnxcccdrqz09v1628l005p1kzgv17wpqgb75nllyfr5103l9";
-      name = "vulkan64";
-    };
+    url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/v/vulkan-amdgpu-pro/vulkan-amdgpu-pro_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
+    sha256 = "sha256:02kavnxcccdrqz09v1628l005p1kzgv17wpqgb75nllyfr5103l9";
+    name = "vulkan64";
+  };
   pkg32 = builtins.fetchurl {
-       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/v/vulkan-amdgpu-pro/vulkan-amdgpu-pro_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_i386.deb";
-       sha256 = "sha256:143r5vcqbh6s699w3y9wg87lnyl77h2g8kmdikcbl44y3q06xm6r";
-       name = "vulkan32";
+    url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/v/vulkan-amdgpu-pro/vulkan-amdgpu-pro_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_i386.deb";
+    sha256 = "sha256:143r5vcqbh6s699w3y9wg87lnyl77h2g8kmdikcbl44y3q06xm6r";
+    name = "vulkan32";
   };
 
   src = if stdenv.system == "x86_64-linux" then pkg64 else pkg32;
-    
+
   dontPatchELF = true;
   sourceRoot = ".";
   nativeBuildInputs = [
-     dpkg
-     patchelf
+    dpkg
+    patchelf
   ];
   buildInputs = [
     libdrm
@@ -37,13 +37,13 @@ stdenv.mkDerivation rec {
     xorg.libxcb
     xorg.libxshmfence
     zlib
-      ];
+  ];
   rpath = lib.makeLibraryPath buildInputs;
-    
+
   unpackPhase = ''
     dpkg -x  $src .
   '';
-  
+
   installPhase = ''
     mkdir -p $out/lib
     mkdir -p $out/share/vulkan/icd.d
diff --git a/pkgs/development/libraries/amdgpu-pro-libs/opengl.nix b/pkgs/development/libraries/amdgpu-pro-libs/opengl.nix
index e17d4d06d6da..e79599d0337c 100644
--- a/pkgs/development/libraries/amdgpu-pro-libs/opengl.nix
+++ b/pkgs/development/libraries/amdgpu-pro-libs/opengl.nix
@@ -1,9 +1,9 @@
-{ pkgs, lib, systemd, xorg ,mesa , stdenv , expat ,openssl, libdrm, zlib, wayland , dpkg, patchelf }:
+{ pkgs, lib, systemd, xorg, mesa, stdenv, expat, openssl, libdrm, zlib, wayland, dpkg, patchelf }:
 
 let
-ver = import ./version.nix {inherit pkgs;};
-suffix = ver.suffix;
-amdbit = ver.amdbit;
+  ver = import ./version.nix { inherit pkgs; };
+  suffix = ver.suffix;
+  amdbit = ver.amdbit;
 in
 stdenv.mkDerivation rec {
   pname = "amdgpu-pro-opengl${suffix}";
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
       name = "libgles2-64";
     })
 
-    
+
   ];
 
 
@@ -83,8 +83,8 @@ stdenv.mkDerivation rec {
   dontStrip = true;
   sourceRoot = ".";
   nativeBuildInputs = [
-     dpkg
-     patchelf
+    dpkg
+    patchelf
   ];
   buildInputs = [
     libdrm
@@ -101,19 +101,19 @@ stdenv.mkDerivation rec {
     wayland
     systemd
     mesa
-      ];
+  ];
   rpath = lib.makeLibraryPath buildInputs;
   unpackPhase = ''
-  for file in $src; do dpkg -x $file .; done
+    for file in $src; do dpkg -x $file .; done
   '';
   installPhase = ''
-  mkdir $out
-  mv opt/amdgpu/lib/${amdbit} $out/lib
-  mv opt/amdgpu/share $out/share
-  mv opt/amdgpu-pro/lib/${amdbit}/* $out/lib
+    mkdir $out
+    mv opt/amdgpu/lib/${amdbit} $out/lib
+    mv opt/amdgpu/share $out/share
+    mv opt/amdgpu-pro/lib/${amdbit}/* $out/lib
 
-  patchelf --set-rpath "$rpath" $out/lib/dri/amdgpu_dri.so
-  for file in "$out/lib/*.so*"; do patchelf --set-rpath "$rpath" $file; done
+    patchelf --set-rpath "$rpath" $out/lib/dri/amdgpu_dri.so
+    for file in "$out/lib/*.so*"; do patchelf --set-rpath "$rpath" $file; done
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/amdgpu-pro-libs/prefixes.nix b/pkgs/development/libraries/amdgpu-pro-libs/prefixes.nix
index 5a2061414206..09c7007187e4 100644
--- a/pkgs/development/libraries/amdgpu-pro-libs/prefixes.nix
+++ b/pkgs/development/libraries/amdgpu-pro-libs/prefixes.nix
@@ -1,91 +1,92 @@
-{pkgs,
-stdenv,
-driversi686Linux,
-pkgsi686Linux,
-amdgpu-pro-libs,
-amdvlk,
-mesa,
-libGL,
-with32bit ? true
+{ pkgs
+, stdenv
+, driversi686Linux
+, pkgsi686Linux
+, amdgpu-pro-libs
+, amdvlk
+, mesa
+, libGL
+, with32bit ? true
 }:
 let
-amf-amd-pro = amdgpu-pro-libs.amf;
-vulkan-amd-pro = amdgpu-pro-libs.vulkan;
-oglp-amd-pro = amdgpu-pro-libs.opengl;
+  amf-amd-pro = amdgpu-pro-libs.amf;
+  vulkan-amd-pro = amdgpu-pro-libs.vulkan;
+  oglp-amd-pro = amdgpu-pro-libs.opengl;
 
-vulkan-amd-pro32 = pkgsi686Linux.amdgpu-pro-libs.vulkan;
-oglp-amd-pro32 = pkgsi686Linux.amdgpu-pro-libs.opengl;
+  vulkan-amd-pro32 = pkgsi686Linux.amdgpu-pro-libs.vulkan;
+  oglp-amd-pro32 = pkgsi686Linux.amdgpu-pro-libs.opengl;
 in
 pkgs.buildEnv {
 
-   name = "amdgpu-pro-prefixes";
-   paths = with pkgs; [
-    (writeShellScriptBin "vk_pro" 
-    ''
-    export DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1
-    export VK_ICD_FILENAMES="${vulkan-amd-pro}/share/vulkan/icd.d/amd_pro_icd64.json"
-    export LD_LIBRARY_PATH="${amf-amd-pro}/lib:$LD_LIBRARY_PATH"
-    ${(if with32bit then ''export VK_ICD_FILENAMES=$VK_ICD_FILENAMES:${vulkan-amd-pro32}/share/vulkan/icd.d/amd_pro_icd32.json'' else "")}
-    "$@"
-    ''
+  name = "amdgpu-pro-prefixes";
+  paths = with pkgs; [
+    (writeShellScriptBin "vk_pro"
+      ''
+        export DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1
+        export VK_ICD_FILENAMES="${vulkan-amd-pro}/share/vulkan/icd.d/amd_pro_icd64.json"
+        export LD_LIBRARY_PATH="${amf-amd-pro}/lib:$LD_LIBRARY_PATH"
+        ${(if with32bit then ''export VK_ICD_FILENAMES=$VK_ICD_FILENAMES:${vulkan-amd-pro32}/share/vulkan/icd.d/amd_pro_icd32.json'' else "")}
+        "$@"
+      ''
     )
-    (writeShellScriptBin "vk_amdvlk" 
-    ''
-    export DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1
-    export VK_ICD_FILENAMES="${amdvlk}/share/vulkan/icd.d/amd_icd64.json"
-    ${(if with32bit then ''export VK_ICD_FILENAMES=$VK_ICD_FILENAMES:${driversi686Linux.amdvlk}/share/vulkan/icd.d/amd_icd32.json'' else "")}
-    "$@"
-    ''
+    (writeShellScriptBin "vk_amdvlk"
+      ''
+        export DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1
+        export VK_ICD_FILENAMES="${amdvlk}/share/vulkan/icd.d/amd_icd64.json"
+        ${(if with32bit then ''export VK_ICD_FILENAMES=$VK_ICD_FILENAMES:${driversi686Linux.amdvlk}/share/vulkan/icd.d/amd_icd32.json'' else "")}
+        "$@"
+      ''
     )
 
-    (writeShellScriptBin "vk_radv" 
-    ''
-    export DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1
-    export VK_ICD_FILENAMES="${mesa.drivers}/share/vulkan/icd.d/radeon_icd.x86_64.json"
-    ${(if with32bit then ''export VK_ICD_FILENAMES=$VK_ICD_FILENAMES:${driversi686Linux.mesa.drivers}/share/vulkan/icd.d/radeon_icd.i686.json'' else "")}
-    "$@"
-    ''
+    (writeShellScriptBin "vk_radv"
+      ''
+        export DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1
+        export VK_ICD_FILENAMES="${mesa.drivers}/share/vulkan/icd.d/radeon_icd.x86_64.json"
+        ${(if with32bit then ''export VK_ICD_FILENAMES=$VK_ICD_FILENAMES:${driversi686Linux.mesa.drivers}/share/vulkan/icd.d/radeon_icd.i686.json'' else "")}
+        "$@"
+      ''
     )
 
-    (writeShellScriptBin "gl_pro" 
-    ''
-    export __GLX_VENDOR_LIBRARY_NAME=amd
-    export LIBGL_DRIVERS_PATH="${oglp-amd-pro}/lib/dri"
-    ${(if with32bit then ''
-    export LD_LIBRARY_PATH="${oglp-amd-pro32}/lib:$LD_LIBRARY_PATH"
-    export LIBGL_DRIVERS_PATH="$LIBGL_DRIVERS_PATH:${oglp-amd-pro32}/lib/dri"
-    '' else "")}
-    export LD_LIBRARY_PATH="${oglp-amd-pro}/lib:$LD_LIBRARY_PATH"
-    "$@"
-    ''
+    (writeShellScriptBin "gl_pro"
+      ''
+        export __GLX_VENDOR_LIBRARY_NAME=amd
+        export LIBGL_DRIVERS_PATH="${oglp-amd-pro}/lib/dri"
+        ${(if with32bit then ''
+        export LD_LIBRARY_PATH="${oglp-amd-pro32}/lib:$LD_LIBRARY_PATH"
+        export LIBGL_DRIVERS_PATH="$LIBGL_DRIVERS_PATH:${oglp-amd-pro32}/lib/dri"
+        '' else "")}
+        export LD_LIBRARY_PATH="${oglp-amd-pro}/lib:$LD_LIBRARY_PATH"
+        "$@"
+      ''
     )
-    (writeShellScriptBin "gl_zink" 
-    ''
-    ${(if with32bit then ''export LD_LIBRARY_PATH="${pkgsi686Linux.libGL}/lib:$LD_LIBRARY_PATH"'' else "")}
-    export LD_LIBRARY_PATH="${libGL}/lib:$LD_LIBRARY_PATH"
-    export __GLX_VENDOR_LIBRARY_NAME=mesa
-    export MESA_LOADER_DRIVER_OVERRIDE=zink
-    export GALLIUM_DRIVER=zink
+    (writeShellScriptBin "gl_zink"
+      ''
+        ${(if with32bit then ''export LD_LIBRARY_PATH="${pkgsi686Linux.libGL}/lib:$LD_LIBRARY_PATH"'' else "")}
+        export LD_LIBRARY_PATH="${libGL}/lib:$LD_LIBRARY_PATH"
+        export __GLX_VENDOR_LIBRARY_NAME=mesa
+        export MESA_LOADER_DRIVER_OVERRIDE=zink
+        export GALLIUM_DRIVER=zink
 
-    "$@"
-    ''
+        "$@"
+      ''
     )
-    (writeShellScriptBin "gl_radeonsi" 
-    ''
-    ${(if with32bit then ''export LD_LIBRARY_PATH="${pkgsi686Linux.libGL}/lib:$LD_LIBRARY_PATH"'' else "")}
-    export LD_LIBRARY_PATH="${libGL}/lib:$LD_LIBRARY_PATH"
-    export __GLX_VENDOR_LIBRARY_NAME=mesa
-    export MESA_LOADER_DRIVER_OVERRIDE=radeonsi
-    export GALLIUM_DRIVER=radeonsi
+    (writeShellScriptBin "gl_radeonsi"
+      ''
+        ${(if with32bit then ''export LD_LIBRARY_PATH="${pkgsi686Linux.libGL}/lib:$LD_LIBRARY_PATH"'' else "")}
+        export LD_LIBRARY_PATH="${libGL}/lib:$LD_LIBRARY_PATH"
+        export __GLX_VENDOR_LIBRARY_NAME=mesa
+        export MESA_LOADER_DRIVER_OVERRIDE=radeonsi
+        export GALLIUM_DRIVER=radeonsi
 
-    "$@"
-    ''
-    )];
+        "$@"
+      ''
+    )
+  ];
 
-    meta = with pkgs.lib; {
+  meta = with pkgs.lib; {
     description = "AMDGPU Pro helper prefixes";
     license = licenses.mit;
-    platforms = [ "x86_64-linux"];
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ materus ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/libraries/amdgpu-pro-libs/version.nix b/pkgs/development/libraries/amdgpu-pro-libs/version.nix
index a1fb531c4ace..f4e5d9aa43df 100644
--- a/pkgs/development/libraries/amdgpu-pro-libs/version.nix
+++ b/pkgs/development/libraries/amdgpu-pro-libs/version.nix
@@ -1,11 +1,11 @@
-{pkgs}:
+{ pkgs }:
 {
-suffix = if pkgs.stdenv.system == "x86_64-linux" then "64" else "32";
-amdbit = if pkgs.stdenv.system == "x86_64-linux" then "x86_64-linux-gnu" else "i386-linux-gnu";
-major="22.40";
-major_short="22.40";
-minor="1577631";
-ubuntu_ver="22.04";
-repo_folder_ver="5.4.5"; 
-amf = "1.4.29";
-}
\ No newline at end of file
+  suffix = if pkgs.stdenv.system == "x86_64-linux" then "64" else "32";
+  amdbit = if pkgs.stdenv.system == "x86_64-linux" then "x86_64-linux-gnu" else "i386-linux-gnu";
+  major = "22.40";
+  major_short = "22.40";
+  minor = "1577631";
+  ubuntu_ver = "22.04";
+  repo_folder_ver = "5.4.5";
+  amf = "1.4.29";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e583096ee841..4fd9ac70de6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19392,7 +19392,7 @@ with pkgs;
     opengl = callPackage ../development/libraries/amdgpu-pro-libs/opengl.nix { };
     prefixes = callPackage ../development/libraries/amdgpu-pro-libs/prefixes.nix { };
   };
-  
+
   amdvlk = callPackage ../development/libraries/amdvlk { };
 
   amf-headers = callPackage ../development/libraries/amf-headers { };
