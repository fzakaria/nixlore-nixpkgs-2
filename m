From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/upower: add a reload trigger if the config changes
Date: Wed, 16 Mar 2022 17:42:23 +0000
Message-ID: <164462.patch.b8cdd82f71b1@nixpkgs.nixlore.dev>
In-Reply-To: <164462@nixpkgs.nixlore.dev>
References: <164462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164462/commits/b8cdd82f71b17ad0b25f320a933a075574b970b4
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should restart the service if its config changes. Since the service
file from the upstream distribution is used, we have to manually add a
trigger for that to happen.
---
 nixos/modules/services/hardware/upower.nix | 35 ++++++++++++----------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
index 81bf497c993d..6a74728711a9 100644
--- a/nixos/modules/services/hardware/upower.nix
+++ b/nixos/modules/services/hardware/upower.nix
@@ -8,6 +8,22 @@ let
 
   cfg = config.services.upower;
 
+  configFile = generators.toINI {} {
+    UPower = {
+      EnableWattsUpPro = cfg.enableWattsUpPro;
+      NoPollBatteries = cfg.noPollBatteries;
+      IgnoreLid = cfg.ignoreLid;
+      UsePercentageForPolicy = cfg.usePercentageForPolicy;
+      PercentageLow = cfg.percentageLow;
+      PercentageCritical = cfg.percentageCritical;
+      PercentageAction = cfg.percentageAction;
+      TimeLow = cfg.timeLow;
+      TimeCritical = cfg.timeCritical;
+      TimeAction = cfg.timeAction;
+      CriticalPowerAction = cfg.criticalPowerAction;
+    };
+  };
+
 in
 
 {
@@ -219,21 +235,10 @@ in
 
     systemd.packages = [ cfg.package ];
 
-    environment.etc."UPower/UPower.conf".text = generators.toINI {} {
-      UPower = {
-        EnableWattsUpPro = cfg.enableWattsUpPro;
-        NoPollBatteries = cfg.noPollBatteries;
-        IgnoreLid = cfg.ignoreLid;
-        UsePercentageForPolicy = cfg.usePercentageForPolicy;
-        PercentageLow = cfg.percentageLow;
-        PercentageCritical = cfg.percentageCritical;
-        PercentageAction = cfg.percentageAction;
-        TimeLow = cfg.timeLow;
-        TimeCritical = cfg.timeCritical;
-        TimeAction = cfg.timeAction;
-        CriticalPowerAction = cfg.criticalPowerAction;
-      };
-    };
+    # this implicitly assumes the package has a `upower.service` unit file
+    systemd.services."upower".restartTriggers = [ configFile ];
+
+    environment.etc."UPower/UPower.conf".text = configFile;
   };
 
 }
