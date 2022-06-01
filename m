From: "lom" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/new-lg4ff: respect enable option
Date: Wed, 01 Jun 2022 21:10:00 +0000
Message-ID: <175837.patch.ec9204d73216@nixpkgs.nixlore.dev>
In-Reply-To: <175837@nixpkgs.nixlore.dev>
References: <175837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175837/commits/ec9204d73216656c97aac904f7db2d1bede2c090
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/new-lg4ff.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/new-lg4ff.nix b/nixos/modules/hardware/new-lg4ff.nix
index 46581e478640..d1cdf0540fc6 100644
--- a/nixos/modules/hardware/new-lg4ff.nix
+++ b/nixos/modules/hardware/new-lg4ff.nix
@@ -17,7 +17,7 @@ in {
     };
   };
 
-  config = {
+  config = lib.mkIf cfg.enable {
     boot = {
       extraModulePackages = [ pkgs.new-lg4ff ];
       kernelModules = [ "hid-logitech-new" ];
