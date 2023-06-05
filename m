From: "Samuel Tam" <heiyiutam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/azure-agent: remove platform assertion
Date: Mon, 05 Jun 2023 16:19:55 +0000
Message-ID: <236110.patch.40b8b53caca2@nixpkgs.nixlore.dev>
In-Reply-To: <236110@nixpkgs.nixlore.dev>
References: <236110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236110/commits/40b8b53caca20e196055ecbb9f25edb79ed75bf8
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Azure now officially supports aarch64-linux. Really should stop ruling out platforms just because they are not x86.
---
 nixos/modules/virtualisation/azure-agent.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index 6e6021cf80fe..705f21c8b20a 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -33,15 +33,11 @@ in
 
   ###### implementation
 
-  config = lib.mkIf cfg.enable {
-    assertions = [{
-      assertion = pkgs.stdenv.hostPlatform.isx86;
-      message = "Azure not currently supported on ${pkgs.stdenv.hostPlatform.system}";
-    }
-      {
-        assertion = config.networking.networkmanager.enable == false;
-        message = "Windows Azure Linux Agent is not compatible with NetworkManager";
-      }];
+  config = mkIf cfg.enable {
+    assertions = singleton {
+      assertion = config.networking.networkmanager.enable == false;
+      message = "Windows Azure Linux Agent is not compatible with NetworkManager";
+    };
 
     boot.initrd.kernelModules = [ "ata_piix" ];
     networking.firewall.allowedUDPPorts = [ 68 ];
