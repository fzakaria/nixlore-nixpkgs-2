From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/sane: use dedicated dynamic user for `saned`
Date: Fri, 09 Jun 2023 15:56:51 +0000
Message-ID: <236869.patch.4d8b134d33d2@nixpkgs.nixlore.dev>
In-Reply-To: <236869@nixpkgs.nixlore.dev>
References: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869/commits/4d8b134d33d2be71ae2e25d91dbb73ef08baad3a
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also allow to add supplemental groups, to which `saned` will get
access to, which might be needed by the service to get access
to certain hardware device nodes.
---
 nixos/modules/services/hardware/sane.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 10801ea771e2..324200e365cb 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -149,11 +149,19 @@ in
       type = types.bool;
       default = false;
       description = lib.mdDoc ''
-        Enable saned network daemon for remote connection to scanners.
+        Enable `saned` network daemon to share local scanners with other remote SANE
+        instances which utilize the `net` backend to connect to remote `saned` instances.
+      '';
+    };
 
-        saned would be run from `scanner` user; to allow
-        access to hardware that doesn't have `scanner` group
-        you should add needed groups to this user.
+    services.saned.extraGroups = mkOption {
+      type = types.listOf types.string;
+      default = [];
+      example = literalExpression "[ \"video\" \"usb\" ]";
+      description = lib.mdDoc ''
+        Additional groups to which the `saned` service will get access to.
+        This might be required, when `saned` needs to access device nodes of scanners
+        protected by a group membership.
       '';
     };
 
@@ -192,8 +200,10 @@ in
         description = "Scanner Service";
         environment = mapAttrs (name: val: toString val) env;
         serviceConfig = {
-          User = "scanner";
-          Group = "scanner";
+          User = "saned";
+          Group = "saned";
+          DynamicUser = true;
+          SupplementaryGroups = [ "lp" "scanner" ] ++ config.services.saned.extraGroups;
           ExecStart = "${pkg}/bin/saned";
         };
       };
