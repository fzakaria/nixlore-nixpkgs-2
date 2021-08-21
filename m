From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildFHSUserEnvBubblewrap: mount vulkan icd's into default location
Date: Sat, 21 Aug 2021 00:40:13 +0000
Message-ID: <135024.patch.98014f032c0e@nixpkgs.nixlore.dev>
In-Reply-To: <135024@nixpkgs.nixlore.dev>
References: <135024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135024/commits/98014f032c0e12593f60a2636e5fc99cbadd94ba
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix | 5 +++++
 pkgs/games/steam/fhsenv.nix                                 | 1 -
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index 23718bf636c6..7f40742a51b5 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -112,6 +112,11 @@ let
       fi
     done
 
+    # Use system's icd.d if available and populated
+    if [ -n "$(ls -A /run/opengl-driver/share/vulkan/icd.d/)" ]; then
+      ro_mounts+=(--ro-bind /run/opengl-driver/share/vulkan/icd.d/ /usr/share/vulkan/icd.d/)
+    fi
+
     if [[ -d ${env}/etc ]]; then
       for i in ${env}/etc/*; do
         path="/''${i##*/}"
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index b2c303caa54f..2970941d9095 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -282,7 +282,6 @@ in buildFHSUserEnv rec {
 
     export STEAM_RUNTIME=${if nativeOnly then "0" else "/steamrt"}
 
-    export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/intel_icd.x86_64.json:/usr/share/vulkan/icd.d/intel_icd.i686.json:/usr/share/vulkan/icd.d/lvp_icd.x86_64.json:/usr/share/vulkan/icd.d/lvp_icd.i686.json:/usr/share/vulkan/icd.d/nvidia_icd.json:/usr/share/vulkan/icd.d/nvidia_icd32.json:/usr/share/vulkan/icd.d/radeon_icd.x86_64.json:/usr/share/vulkan/icd.d/radeon_icd.i686.json
   '' + extraProfile;
 
   runScript = writeScript "steam-wrapper.sh" ''
