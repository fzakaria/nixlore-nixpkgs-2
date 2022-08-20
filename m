From: "Charlie Moog" <moogcharlie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] firewall: add warning when firewall used with docker
Date: Sat, 20 Aug 2022 20:21:56 +0000
Message-ID: <187637.patch.905178af54da@nixpkgs.nixlore.dev>
In-Reply-To: <187637@nixpkgs.nixlore.dev>
References: <187637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187637/commits/905178af54da1a63e2d2af045ab7ff34abb885e7
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker does not always abide by the network firewall rules
and can cause unexpected behavior.
---
 nixos/modules/services/networking/firewall.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 48cb83e344ec..69823ea33c42 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -535,6 +535,13 @@ in
   # built but not started by default?
   config = mkIf cfg.enable {
 
+    warnings =
+      if (config.services.firewall.enable && config.virtualisation.docker.enable)
+      then [
+        ''You have enabled `networking.firewall` and `virtualisation.docker`. Be aware that `docker`
+        does not abide by the network firewall policies and may expose ports.''
+      ] else [ ];
+
     networking.firewall.trustedInterfaces = [ "lo" ];
 
     environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;
