From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] azure: Disable azure agent
Date: Sun, 04 Jun 2023 08:48:27 +0000
Message-ID: <235902.patch.ad0e55f17953@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/ad0e55f17953ce0a146f83f02e22c297a064fea0
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone whant to use Azure Agent. They can import azure-agent.nix
and enable with virtualisation.azure.agent.enable = true.
---
 nixos/modules/virtualisation/azure.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/virtualisation/azure.nix b/nixos/modules/virtualisation/azure.nix
index cd1ffdb6cbcc..88a09e84c8ae 100644
--- a/nixos/modules/virtualisation/azure.nix
+++ b/nixos/modules/virtualisation/azure.nix
@@ -4,9 +4,6 @@ with lib;
 {
   imports = [ ../profiles/headless.nix ];
 
-  require = [ ./azure-agent.nix ];
-  virtualisation.azure.agent.enable = true;
-
   boot.kernelParams = [ "console=ttyS0" "earlyprintk=ttyS0" "rootdelay=300" "panic=1" "boot.panic_on_fail" ];
   boot.initrd.kernelModules = [ "hv_vmbus" "hv_netvsc" "hv_utils" "hv_storvsc" ];
 
