From: "Elias Lawson-Fox" <me@eliaslfox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: Only install nvidia-persistenced when enabled
Date: Tue, 16 Jun 2020 21:11:16 +0000
Message-ID: <90639.patch.95f23fe9dec3@nixpkgs.nixlore.dev>
In-Reply-To: <90639@nixpkgs.nixlore.dev>
References: <90639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90639/commits/95f23fe9dec3bce151c95a0d480f94961f396c1a
X-GitHub-Login: eliaslfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia-persistenced is now only installed when
hardware.nvidia.nvidiaPersistenced is enabled instead of always.
---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 6328971492c5..be908e875f1e 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -233,7 +233,7 @@ in
     hardware.opengl.extraPackages32 = optional offloadCfg.enable nvidia_libs32;
 
     environment.systemPackages = [ nvidia_x11.bin nvidia_x11.settings ]
-      ++ filter (p: p != null) [ nvidia_x11.persistenced ];
+      ++ filter (p: p != null && nvidiaPersistencedEnabled ) [ nvidia_x11.persistenced ];
 
     systemd.packages = optional cfg.powerManagement.enable nvidia_x11.out;
 
