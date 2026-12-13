From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlp: inherit x86_energy_perf_policy from config.boot kernelPackages
Date: Sun, 13 Dec 2026 12:43:09 +0000
Message-ID: <601834.patch.e84e6ddbe5f3@nixpkgs.nixlore.dev>
In-Reply-To: <601834@nixpkgs.nixlore.dev>
References: <601834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601834/commits/e84e6ddbe5f3596a241291356bc86ba16e951c85
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/services/hardware/tlp.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index faf4d18b503e..af3dbc3809ce 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -63,8 +63,16 @@ in
 
       package = lib.mkOption {
         type = lib.types.package;
-        default = pkgs.tlp.override { inherit enableRDW; };
-        defaultText = "pkgs.tlp.override { enableRDW = config.networking.networkmanager.enable; }";
+        default = pkgs.tlp.override {
+          inherit enableRDW;
+          inherit (config.boot.kernelPackages) x86_energy_perf_policy;
+        };
+        defaultText = lib.literalExpression ''
+          pkgs.tlp.override {
+            enableRDW = config.networking.networkmanager.enable;
+            inherit (config.boot.kernelPackages) x86_energy_perf_policy;
+          }
+        '';
         description = "The tlp package to use.";
       };
     };
