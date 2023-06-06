From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] nixos/qemu-vm: add `virtualisation.memorySize < 2048` assertion on 32bit
Date: Tue, 06 Jun 2023 21:17:50 +0000
Message-ID: <236361.patch.8a12d9d2b1d2@nixpkgs.nixlore.dev>
In-Reply-To: <236361@nixpkgs.nixlore.dev>
References: <236361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236361/commits/8a12d9d2b1d2f88a844f7b9a70bc18513868c1ad
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5dbd4f32433b4f8511c702ee8bb66e8b4fff7b87)
---
 nixos/modules/virtualisation/qemu-vm.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 5f6bf4b39e97..5dfc77cb428a 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -863,7 +863,13 @@ in
                   The address must be in the default VLAN (10.0.2.0/24).
               '';
           }
-        ]));
+        ])) ++ [
+          { assertion = pkgs.stdenv.hostPlatform.is32bit && cfg.memorySize < 2047;
+            message = ''
+              virtualisation.memorySize is above 2047, but qemu is only able to allocate 2047MB RAM on 32bit max.
+            '';
+          }
+        ];
 
     warnings =
       optional (
