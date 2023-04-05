From: "Dmitriy Nikiforov" <tuningiposadka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] xmrig: remove cuda.architectures; alias addOpenGLRunpath.driverLink; set explicit path to NVRTC
Date: Wed, 05 Apr 2023 18:06:59 +0000
Message-ID: <224848.patch.13c41f4d4e41@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/13c41f4d4e41f99918a346ecd18c24157ec17387
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/xmrig.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
index d9984487594a..1bfbe613ee78 100644
--- a/nixos/modules/services/misc/xmrig.nix
+++ b/nixos/modules/services/misc/xmrig.nix
@@ -1,4 +1,4 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, addOpenGLRunpath, ... }:
 
 
 let
@@ -7,7 +7,7 @@ let
     if cfg.cuda.enable then {
       cuda.enabled = true;
       cuda.loader = "${pkgs.xmrig-cuda}/lib/libxmrig-cuda.so";
-      cuda.nvml = "/run/opengl-driver/lib/libnvidia-ml.so";
+      cuda.nvml = "${addOpenGLRunpath.driverLink}/lib/libnvidia-ml.so";
     } // cfg.settings
     else cfg.settings;
 
@@ -61,14 +61,6 @@ with lib;
         default = false;
         description = lib.mdDoc "Enable CUDA plugin.";
       };
-      cuda.archectictures = mkOption {
-        type = types.listOf types.int;
-        default = [ 30 35 60 70 75 80 ];
-        description = lib.mdDoc ''
-          List of supported CUDA versions.
-          Select for your GPU: https://developer.nvidia.com/cuda-gpus#compute
-        '';
-      };
     };
   };
 
