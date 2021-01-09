From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] nixos/docker: remove nvidia-container-runtime/config.toml creation from module
Date: Sat, 09 Jan 2021 15:05:08 +0000
Message-ID: <108862.patch.8f1a64953ebb@nixpkgs.nixlore.dev>
In-Reply-To: <108862@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862/commits/8f1a64953ebb0d8cb53d20cc74bea2a894a98a2b
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index ec257801b330..3efb13c2912d 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -215,9 +215,6 @@ in
           message = "Option enableNvidia requires 32bit support libraries";
         }];
     }
-    (mkIf cfg.enableNvidia {
-      environment.etc."nvidia-container-runtime/config.toml".source = "${pkgs.nvidia-docker}/etc/config.toml";
-    })
   ]);
 
   imports = [
