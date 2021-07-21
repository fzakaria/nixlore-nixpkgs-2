From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam/fhsenv: re-order VK_ICD files
Date: Wed, 21 Jul 2021 21:02:21 +0000
Message-ID: <130984.patch.81f608557d87@nixpkgs.nixlore.dev>
In-Reply-To: <130984@nixpkgs.nixlore.dev>
References: <130984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130984/commits/81f608557d874ad6f092f710edfbedd1e0cdeb21
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Order VK_ICD_FILENAMES by preferring more specific drivers
before generic ones.
---
 pkgs/games/steam/fhsenv.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index b2c303caa54f..a8fd9a9a02bc 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -282,7 +282,23 @@ in buildFHSUserEnv rec {
 
     export STEAM_RUNTIME=${if nativeOnly then "0" else "/steamrt"}
 
-    export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/intel_icd.x86_64.json:/usr/share/vulkan/icd.d/intel_icd.i686.json:/usr/share/vulkan/icd.d/lvp_icd.x86_64.json:/usr/share/vulkan/icd.d/lvp_icd.i686.json:/usr/share/vulkan/icd.d/nvidia_icd.json:/usr/share/vulkan/icd.d/nvidia_icd32.json:/usr/share/vulkan/icd.d/radeon_icd.x86_64.json:/usr/share/vulkan/icd.d/radeon_icd.i686.json
+    # attempt to order ICD files in order of likely desirability
+    vk_prefixes=(
+      nvidia
+      radeon
+      intel
+      lvp
+    )
+
+    export VK_ICD_FILENAMES=
+    for prefix in "''${vk_prefixes[@]}"; do
+      for icd_filename in "$prefix"_icd.{x86_64,i686}.json; do
+        icd_filepath=/usr/share/vulkan/icd.d/''${arch_icd}
+        if [ -e "$icd_filepath" ]; then
+          export VK_ICD_FILENAMES=''${VK_ICD_FILENAMES}''${VK_ICD_FILENAMES:+:}"$icd_filepath"
+        fi
+      done
+    done
   '' + extraProfile;
 
   runScript = writeScript "steam-wrapper.sh" ''
