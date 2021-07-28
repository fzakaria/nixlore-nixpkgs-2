From: "Michael Francis" <edude03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Only include ipsecTools if using ipsec
Date: Wed, 28 Jul 2021 09:24:12 +0000
Message-ID: <131792.patch.6526d0e5c322@nixpkgs.nixlore.dev>
In-Reply-To: <131792@nixpkgs.nixlore.dev>
References: <131792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131792/commits/6526d0e5c322d6736a484b56198908305618555a
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit adc368d2fc7dd74beb8486ff72880ed0212abb0d)
---
 nixos/modules/virtualisation/openvswitch.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index c6a3ceddc3e0..a351974b4814 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -66,9 +66,7 @@ in {
     };
 
   in (mkMerge [{
-
-    environment.systemPackages = [ cfg.package pkgs.ipsecTools ];
-
+    environment.systemPackages = [ cfg.package ];
     boot.kernelModules = [ "tun" "openvswitch" ];
 
     boot.extraModulePackages = [ cfg.package ];
@@ -146,6 +144,8 @@ in {
 
   }
   (mkIf (cfg.ipsec && (versionOlder cfg.package.version "2.6.0")) {
+    environment.systemPackages = [ pkgs.ipsecTools ];
+  
     services.racoon.enable = true;
     services.racoon.configPath = "${runDir}/ipsec/etc/racoon/racoon.conf";
 
