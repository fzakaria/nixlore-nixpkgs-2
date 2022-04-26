From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Update for vulkan fix
Date: Tue, 26 Apr 2022 16:28:03 +0000
Message-ID: <170443.patch.19e7106e45c2@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/19e7106e45c2faf57e332021f552c62380eb75bf
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/wrapper.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ue5/wrapper.nix b/pkgs/games/ue5/wrapper.nix
index beacd5851164..39fac8cb7b15 100644
--- a/pkgs/games/ue5/wrapper.nix
+++ b/pkgs/games/ue5/wrapper.nix
@@ -41,6 +41,7 @@
 , gio-sharp
 , at-spi2-core
 , ue5-unwrapped
+, bashInteractive
 , ... }:
 
 let
@@ -94,7 +95,7 @@ let
 in buildFHSUserEnvBubblewrap {
   name = "UnrealEditor";
 
-  # Adapated from Steam wrapper
+  # Adapted from Steam wrapper
   extraBuildCommands = ''
     if [ -f $out/usr/share/vulkan/icd.d/nvidia_icd.json ]; then
       cp $out/usr/share/vulkan/icd.d/nvidia_icd{,32}.json
@@ -110,7 +111,6 @@ in buildFHSUserEnvBubblewrap {
     export UE_USE_SYSTEM_MONO=1
     export UE_USE_SYSTEM_DOTNET=1
     export DOTNET_ROOT=$(dirname $(realpath $(which dotnet)))
-    export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/intel_icd.x86_64.json:/usr/share/vulkan/icd.d/intel_icd.i686.json:/usr/share/vulkan/icd.d/lvp_icd.x86_64.json:/usr/share/vulkan/icd.d/lvp_icd.i686.json:/usr/share/vulkan/icd.d/nvidia_icd.json:/usr/share/vulkan/icd.d/nvidia_icd32.json:/usr/share/vulkan/icd.d/radeon_icd.x86_64.json:/usr/share/vulkan/icd.d/radeon_icd.i686.json
     export __GL_SHADER_DISK_CACHE_SKIP_CLEANUP=1
 
     sharedir="${ue5-unwrapped}"
@@ -135,6 +135,8 @@ in buildFHSUserEnvBubblewrap {
   targetPkgs = pkgs: with pkgs; [
     dotnet-sdk_3
     pkg-config
+    coreutils
+    which
     git
     python2
     mono
