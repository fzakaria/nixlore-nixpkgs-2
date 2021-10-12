From: "Abdelhakim Qbaich" <abdelhakim@qbaich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-x11: fix power management assertion
Date: Tue, 12 Oct 2021 06:38:02 +0000
Message-ID: <141335.patch.6fa5d8ff3c88@nixpkgs.nixlore.dev>
In-Reply-To: <141335@nixpkgs.nixlore.dev>
References: <141335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141335/commits/6fa5d8ff3c884e599e9d1f45659df4c70678de26
X-GitHub-Login: abdelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index b9eb7f69ef43..cf30b764964d 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -213,7 +213,7 @@ in
       }
 
       {
-        assertion = cfg.powerManagement.enable -> offloadCfg.enable;
+        assertion = (cfg.powerManagement.enable && cfg.powerManagement.finegrained) -> offloadCfg.enable;
         message = "Fine-grained power management requires offload to be enabled.";
       }
 
