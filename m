From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: implement systemd.network-wait-online.ignore option
Date: Wed, 21 Jun 2023 10:49:59 +0000
Message-ID: <238939.patch.03816b4dc6bd@nixpkgs.nixlore.dev>
In-Reply-To: <238939@nixpkgs.nixlore.dev>
References: <238939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238939/commits/03816b4dc6bdfa6f5196d13e1de37529936a6529
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9557cf45d562..43076d782c14 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -345,6 +345,15 @@ in
       '';
     };
 
+    systemd.network-wait-online.ignore = mkOption {
+      default = [ ];
+      example = [ "enp2s1" ];
+      type = with types; listOf str;
+      description = lib.mdDoc ''
+        Interfaces to ignore, when waiting for network online.
+      '';
+    };
+
     systemd.additionalUpstreamSystemUnits = mkOption {
       default = [ ];
       type = types.listOf types.str;
@@ -606,6 +615,16 @@ in
     systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
     systemd.services.systemd-importd.environment = proxy_env;
     systemd.services.systemd-pstore.wantedBy = [ "sysinit.target" ]; # see #81138
+    systemd.services.systemd-networkd-wait-online.serviceConfig.ExecStart = mkIf
+      (0 != length config.systemd.network-wait-online.ignore) [
+        "" # clear old command
+        "${config.systemd.package}/lib/systemd/systemd-networkd-wait-online ${
+          toString
+            (map
+              (ig: "--ignore ${escapeShellArg ig}")
+              config.systemd.network-wait-online.ignore)
+        }"
+      ];
 
     # NixOS has kernel modules in a different location, so override that here.
     systemd.services.kmod-static-nodes.unitConfig.ConditionFileNotEmpty = [
