From: "rebecca skinner" <rebecca@rebeccaskinner.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/hardware/video/nvidia: Fix incorrect reference to 'nvidiaSettings'
Date: Thu, 09 Sep 2021 04:36:32 +0000
Message-ID: <137157.patch.e7996ab6cef2@nixpkgs.nixlore.dev>
In-Reply-To: <137157@nixpkgs.nixlore.dev>
References: <137157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137157/commits/e7996ab6cef26b3885ee0d337bcbd7de75c2988f
X-GitHub-Login: rebeccaskinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes a bug caused by an incorrect reference to
'nvidiaSettings' rather than 'cfg.nvidiaSettings'. The bug caused
the system to not build when using the nvidia drivers.

Tested on my local machine.
---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index cf87ca5377dd..936bac50e4bb 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -290,7 +290,7 @@ in
     hardware.opengl.extraPackages32 = optional offloadCfg.enable nvidia_x11.lib32;
 
     environment.systemPackages = [ nvidia_x11.bin ]
-      ++ optionals nvidiaSettings [ nvidia_x11.settings ]
+      ++ optionals cfg.nvidiaSettings [ nvidia_x11.settings ]
       ++ optionals nvidiaPersistencedEnabled [ nvidia_x11.persistenced ];
 
     systemd.packages = optional cfg.powerManagement.enable nvidia_x11.out;
