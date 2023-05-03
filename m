From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test: fix cage
Date: Wed, 03 May 2023 17:49:32 +0000
Message-ID: <229711.patch.758adbd59c88@nixpkgs.nixlore.dev>
In-Reply-To: <229711@nixpkgs.nixlore.dev>
References: <229711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229711/commits/758adbd59c8880a13b1f43bab90d86884642cfd4
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
index db1b7854673d..a8d7a6c1c4b7 100644
--- a/nixos/tests/cage.nix
+++ b/nixos/tests/cage.nix
@@ -20,13 +20,13 @@ import ./make-test-python.nix ({ pkgs, ...} :
     };
 
     # Need to switch to a different GPU driver than the default one (-vga std) so that Cage can launch:
-    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
+    virtualisation.qemu.options = [ "-vga none" "-device virtio-vga-gl" "-display gtk,gl=on" ];
   };
 
   enableOCR = true;
 
   testScript = { nodes, ... }: let
-    user = nodes.machine.config.users.users.alice;
+    user = nodes.machine.users.users.alice;
   in ''
     with subtest("Wait for cage to boot up"):
         start_all()
