From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/33] nixos/networkd: add BFIFO options
Date: Tue, 28 Feb 2023 01:19:26 +0000
Message-ID: <218721.patch.d9e1963a158f@nixpkgs.nixlore.dev>
In-Reply-To: <218721@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721/commits/d9e1963a158f38b95a21171a0ed400a2c2575b7a
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 21dc14be5113..99c72e845198 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1173,6 +1173,14 @@ let
         (assertInt "PerturbPeriodSec")
       ];
 
+      sectionBFIFO = checkUnitConfig "BFIFO" [
+        (assertOnlyFields [
+          "Parent"
+          "Handle"
+          "LimitBytes"
+        ])
+      ];
+    };
       sectionPFIFO = checkUnitConfig "PFIFO" [
         (assertOnlyFields [
           "Parent"
@@ -1927,6 +1935,17 @@ let
       '';
     };
 
+    bfifoConfig = mkOption {
+      default = {};
+      example = { Parent = "ingress"; LimitBytes = "20K"; };
+      type = types.addCheck (types.attrsOf unitOption) check.network.sectionBFIFO;
+      description = lib.mdDoc ''
+        Each attribute in this set specifies an option in the
+        `[BFIFO]` section of the unit.  See
+        {manpage}`systemd.network(5)` for details.
+      '';
+    };
+
     pfifoConfig = mkOption {
       default = {};
       example = { Parent = "ingress"; PacketLimit = "300"; };
@@ -2397,6 +2416,10 @@ let
           [StochasticFairnessQueueing]
           ${attrsToSection def.stochasticFairnessQueueingConfig}
         ''
+        + optionalString (def.bfifoConfig != { }) ''
+          [BFIFO]
+          ${attrsToSection def.bfifoConfig}
+        ''
         + optionalString (def.pfifoConfig != { }) ''
           [PFIFO]
           ${attrsToSection def.pfifoConfig}
