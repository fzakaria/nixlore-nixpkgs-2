From: "Rien Maertens" <rien.maertens@posteo.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: add option neededForBoot
Date: Fri, 14 Jan 2022 16:12:20 +0000
Message-ID: <155017.patch.f2365636f85e@nixpkgs.nixlore.dev>
In-Reply-To: <155017@nixpkgs.nixlore.dev>
References: <155017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155017/commits/f2365636f85e40d821c0feed46acef7142688e68
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an option neededForBoot which is default set to true (old
behavior). If set to false, the network-address-${device} service
doesn't bind to the device anymore and will not block booting if the
device is not present.
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 2 +-
 nixos/modules/tasks/network-interfaces.nix          | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 19f2be2c4a25..274314f7c8a6 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -180,7 +180,7 @@ let
             # order before network-setup because the routes that are configured
             # there may need ip addresses configured
             before = [ "network-setup.service" ];
-            bindsTo = deviceDependency i.name;
+            bindsTo = mkIf i.neededForBoot (deviceDependency i.name);
             after = [ "network-pre.target" ] ++ (deviceDependency i.name);
             serviceConfig.Type = "oneshot";
             serviceConfig.RemainAfterExit = true;
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 854badb23f69..195ba0bcc5ce 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -295,6 +295,12 @@ let
           description = "Wether to enable wol on this interface.";
         };
       };
+
+      neededForBoot = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Whether to depend on the presence of this device on boot. Set this to false if this is a pluggable ethernet device (like an Ethernet USB dongle).";
+      };
     };
 
     config = {
