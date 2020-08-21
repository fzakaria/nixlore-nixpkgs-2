From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/network-interfaces: fix too restrictive assertion on DHCP for bridges
Date: Fri, 21 Aug 2020 18:13:36 +0000
Message-ID: <95917.patch.137b9455e787@nixpkgs.nixlore.dev>
In-Reply-To: <95917@nixpkgs.nixlore.dev>
References: <95917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95917/commits/137b9455e787a40dea1e6746e0763fc3582356e3
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old assertion rejected sensible NixOS configs like this:
```
{
  networking.useDHCP = true; # this is the NixOS default
  networking.bridges.mybr.interfaces = [];
  networking.interfaces.mybr.useDHCP = false;
}
```
This config reflects the common use case of enabling DHCP for physical
NICs while adding a statically configured bridge.

Configs of this kind are now allowed.

All configs rejected by the new assertion were also
rejected by the old assertion.
---
 nixos/modules/tasks/network-interfaces.nix | 24 ++++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 19bb0655af21..a6c80e18cf06 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -975,18 +975,24 @@ in
         message = ''
           Temporary addresses are only needed when IPv6 is enabled.
         '';
-      })) ++ [
-        {
-          assertion = cfg.useDHCP -> cfg.bridges == {};
+      })) ++ [(
+        let
+          bridgesWithUnsetDCHP = builtins.filter (br:
+            (!builtins.hasAttr br cfg.interfaces)
+            || cfg.interfaces.${br}.useDHCP == null
+          ) (builtins.attrNames cfg.bridges);
+        in {
+          assertion = cfg.useDHCP -> (length bridgesWithUnsetDCHP == 0);
           message = ''
-            There are the bridges [ ${builtins.toString (builtins.attrNames cfg.bridges)} ] configured while `networking.useDHCP` is enabled.
-            dhcpcd doesn't give IPv4 addresses to bridges by default anymore,
-            so you have to set `networking.useDHCP = false` and then whitelist
-            every interface you need DHCP on with
-            `networking.interfaces.<name?>.useDHCP = true`.
+            The bridges [ ${builtins.toString bridgesWithUnsetDCHP} ] have no explicit `useDHCP` option
+            set while `networking.useDHCP` is enabled.
+
+            dhcpcd changed its behaviour by not assigning IPv4 addresses to bridges by default anymore.
+            To ensure all bridges keep working as you intended, you must explitly set `useDHCP` like this:
+            `networking.interfaces.<bridgeName?>.useDHCP = true/false`.
           '';
         }
-      ] ++ [
+      )] ++ [
         {
           assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
           message = "Invalid value given to the networking.hostId option.";
