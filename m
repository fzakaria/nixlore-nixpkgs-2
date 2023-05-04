From: "materus" <materus@podkos.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] amdgpu-pro-libs: change fetchurl
Date: Thu, 04 May 2023 12:09:00 +0000
Message-ID: <229886.patch.2ff828e7f210@nixpkgs.nixlore.dev>
In-Reply-To: <229886@nixpkgs.nixlore.dev>
References: <229886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229886/commits/2ff828e7f210f9d367cda6a8accb65789833cd47
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/amdgpu-pro-libs/amf.nix         |  6 ++---
 .../libraries/amdgpu-pro-libs/default.nix     |  6 ++---
 .../libraries/amdgpu-pro-libs/opengl.nix      | 22 +++++++++----------
 3 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/amdgpu-pro-libs/amf.nix b/pkgs/development/libraries/amdgpu-pro-libs/amf.nix
index e88e217edbaf..f881ec804150 100644
--- a/pkgs/development/libraries/amdgpu-pro-libs/amf.nix
+++ b/pkgs/development/libraries/amdgpu-pro-libs/amf.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, stdenv, libdrm, dpkg, vulkan-loader, patchelf }:
+{ pkgs, lib, stdenv, libdrm, dpkg, vulkan-loader, patchelf, fetchurl }:
 
 let
   ver = import ./version.nix { inherit pkgs; };
@@ -12,12 +12,12 @@ stdenv.mkDerivation rec {
 
 
   src = [
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/a/amf-amdgpu-pro/amf-amdgpu-pro_${ver.amf}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:038d39lji5n85lg22mbxr7fq3nldwyrslkr5z94hp94g2l8ar5x5";
       name = "amf";
     })
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/liba/libamdenc-amdgpu-pro/libamdenc-amdgpu-pro_1.0-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:0l0bfd2ayfhn15jk8cf8xnl2lgrcwpmc3c70qw3gf53jxrp5h0zs";
       name = "libamdenc";
diff --git a/pkgs/development/libraries/amdgpu-pro-libs/default.nix b/pkgs/development/libraries/amdgpu-pro-libs/default.nix
index 39277e420135..157fbfd4ac9f 100644
--- a/pkgs/development/libraries/amdgpu-pro-libs/default.nix
+++ b/pkgs/development/libraries/amdgpu-pro-libs/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, xorg, stdenv, openssl, libdrm, zlib, dpkg, patchelf }:
+{ pkgs, lib, xorg, stdenv, openssl, libdrm, zlib, dpkg, patchelf, fetchurl }:
 
 let
   ver = import ./version.nix { inherit pkgs; };
@@ -10,12 +10,12 @@ stdenv.mkDerivation rec {
   version = ver.repo_folder_ver;
 
 
-  pkg64 = builtins.fetchurl {
+  pkg64 = fetchurl {
     url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/v/vulkan-amdgpu-pro/vulkan-amdgpu-pro_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
     sha256 = "sha256:02kavnxcccdrqz09v1628l005p1kzgv17wpqgb75nllyfr5103l9";
     name = "vulkan64";
   };
-  pkg32 = builtins.fetchurl {
+  pkg32 = fetchurl {
     url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/v/vulkan-amdgpu-pro/vulkan-amdgpu-pro_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_i386.deb";
     sha256 = "sha256:143r5vcqbh6s699w3y9wg87lnyl77h2g8kmdikcbl44y3q06xm6r";
     name = "vulkan32";
diff --git a/pkgs/development/libraries/amdgpu-pro-libs/opengl.nix b/pkgs/development/libraries/amdgpu-pro-libs/opengl.nix
index e79599d0337c..3b96592490d2 100644
--- a/pkgs/development/libraries/amdgpu-pro-libs/opengl.nix
+++ b/pkgs/development/libraries/amdgpu-pro-libs/opengl.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, systemd, xorg, mesa, stdenv, expat, openssl, libdrm, zlib, wayland, dpkg, patchelf }:
+{ pkgs, lib, systemd, xorg, mesa, stdenv, expat, openssl, libdrm, zlib, wayland, dpkg, patchelf, fetchurl }:
 
 let
   ver = import ./version.nix { inherit pkgs; };
@@ -12,31 +12,31 @@ stdenv.mkDerivation rec {
 
   src64 = [
     #libgl
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libgl1-amdgpu-pro-oglp-dri_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:05ywwnscbfjd4jg76vfgq18zjymxph69hz58i2jn8gw6aqcpi36j";
       name = "libgl-dri64";
     })
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libgl1-amdgpu-pro-oglp-glx_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:0spad30ifhycll3jm5da4skxmv42v5kjkxc5cv0j719zqrnqrlj4";
       name = "libgl-glx64";
     })
     #egl
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libegl1-amdgpu-pro-oglp_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:1m4scayyw0w3cixpl3qb494bc7p0djby32g305r49g8zxp047msw";
       name = "libegl64";
     })
     #gles1
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libgles1-amdgpu-pro-oglp_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:0rkr6r7mx2zrp327wzg8jc41x0vgrhqsrlj51a78gqcxzyarfngk";
       name = "libgles1-64";
     })
 
     #gles2
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libgles2-amdgpu-pro-oglp_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_amd64.deb";
       sha256 = "sha256:1rcc7xsag3gfszyz426bkk0ipbxazf6c2ws5zw2x8br2wdi2wq4x";
       name = "libgles2-64";
@@ -48,31 +48,31 @@ stdenv.mkDerivation rec {
 
   src32 = [
     #libgl
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libgl1-amdgpu-pro-oglp-dri_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_i386.deb";
       sha256 = "sha256:1iak5yr2l3i5pvb2936xfknpm07zlqldjb4rnx7xy6n8w6aw1dhg";
       name = "libgl-dri32";
     })
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libgl1-amdgpu-pro-oglp-glx_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_i386.deb";
       sha256 = "sha256:06iqjnw782fdc16j621k0cmhbnc7x6hn00qky3llz7p5ybnpk9vp";
       name = "libgl-glx32";
     })
     #egl
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libegl1-amdgpu-pro-oglp_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_i386.deb";
       sha256 = "sha256:16574pgrm8946jfnyyfa9n6sjdjvvbp11kqjkfib3gjh9y3kmmw6";
       name = "libegl32";
     })
     #gles1
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libgles1-amdgpu-pro-oglp_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_i386.deb";
       sha256 = "sha256:09pjxxgg7zjn5b61109va8w7xv5i3zdk627z92lpb4f48fy2i325";
       name = "libgles1-32";
     })
 
     #gles2
-    (builtins.fetchurl {
+    (fetchurl {
       url = "https://repo.radeon.com/amdgpu/${ver.repo_folder_ver}/ubuntu/pool/proprietary/o/oglp-amdgpu-pro/libgles2-amdgpu-pro-oglp_${ver.major_short}-${ver.minor}.${ver.ubuntu_ver}_i386.deb";
       sha256 = "sha256:02w7lfl38xnw7gx90gpic6pf4xfm413k9ixp8qimsvn8irk8y45g";
       name = "libgles2-32";
