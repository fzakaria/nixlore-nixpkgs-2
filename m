From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] nixos/anbox: Use anbox kernel modules only on compatible kernels.
Date: Fri, 04 Jun 2021 02:26:04 +0000
Message-ID: <125600.patch.dcb8dd5b9e3c@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600/commits/dcb8dd5b9e3c506dbd95f1f18d4f8b9d5f20659a
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing so allows using a properly configured new enough kernel with
Anbox.
---
 nixos/modules/virtualisation/anbox.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
index 7b096bd1a9fb..a1f5151e82c7 100644
--- a/nixos/modules/virtualisation/anbox.nix
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -74,7 +74,13 @@ in
     environment.systemPackages = with pkgs; [ anbox ];
 
     boot.kernelModules = [ "ashmem_linux" "binder_linux" ];
-    boot.extraModulePackages = [ kernelPackages.anbox ];
+    boot.extraModulePackages =
+      let
+        inherit (kernelPackages) kernel;
+      in
+      # Inverted condition from `meta.broken` on `kernelPackages.anbox`.
+      optional (kernel.kernelAtLeast "4.4" && kernel.kernelOlder "5.5") kernelPackages.anbox
+    ;
 
     services.udev.extraRules = ''
       KERNEL=="ashmem", NAME="%k", MODE="0666"
