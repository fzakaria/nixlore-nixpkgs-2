From: "Dmitriy Nikiforov" <tuningiposadka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] xmrig: add CUDA options
Date: Wed, 05 Apr 2023 18:06:56 +0000
Message-ID: <224848.patch.987202706b91@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/987202706b91b09dfce0e4a36b6cccdd27a7c5ea
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/xmrig.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
index d2aa3df45d53..d9984487594a 100644
--- a/nixos/modules/services/misc/xmrig.nix
+++ b/nixos/modules/services/misc/xmrig.nix
@@ -3,9 +3,16 @@
 
 let
   cfg = config.services.xmrig;
+  settings =
+    if cfg.cuda.enable then {
+      cuda.enabled = true;
+      cuda.loader = "${pkgs.xmrig-cuda}/lib/libxmrig-cuda.so";
+      cuda.nvml = "/run/opengl-driver/lib/libnvidia-ml.so";
+    } // cfg.settings
+    else cfg.settings;
 
   json = pkgs.formats.json { };
-  configFile = json.generate "config.json" cfg.settings;
+  configFile = json.generate "config.json" settings;
 in
 
 with lib;
@@ -48,6 +55,20 @@ with lib;
           for details on supported values.
         '';
       };
+
+      cuda.enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Enable CUDA plugin.";
+      };
+      cuda.archectictures = mkOption {
+        type = types.listOf types.int;
+        default = [ 30 35 60 70 75 80 ];
+        description = lib.mdDoc ''
+          List of supported CUDA versions.
+          Select for your GPU: https://developer.nvidia.com/cuda-gpus#compute
+        '';
+      };
     };
   };
 
