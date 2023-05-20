From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nix-optimise: persist timer
Date: Sat, 20 May 2023 00:47:34 +0000
Message-ID: <232920.patch.f2ea5c05c14e@nixpkgs.nixlore.dev>
In-Reply-To: <232920@nixpkgs.nixlore.dev>
References: <232920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232920/commits/f2ea5c05c14e7c8ea962058f3028c2aca45993cd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise the timer might never run on laptops which could be shutdown
during the night
---
 nixos/modules/services/misc/nix-optimise.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
index 58fc1ea4162a..0398229a13da 100644
--- a/nixos/modules/services/misc/nix-optimise.nix
+++ b/nixos/modules/services/misc/nix-optimise.nix
@@ -33,12 +33,19 @@ in
       }
     ];
 
-    systemd.services.nix-optimise = lib.mkIf config.nix.enable {
-      description = "Nix Store Optimiser";
-      # No point this if the nix daemon (and thus the nix store) is outside
-      unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";
-      serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
-      startAt = lib.optionals cfg.automatic cfg.dates;
+    systemd = lib.mkIf config.nix.enable {
+      services.nix-optimise = {
+        description = "Nix Store Optimiser";
+        # No point this if the nix daemon (and thus the nix store) is outside
+        unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";
+        serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
+        startAt = lib.optionals cfg.automatic cfg.dates;
+      };
+
+      timers.nix-optimise.timerConfig = {
+        Persistent = true;
+        RandomizedDelaySec = 1800;
+      };
     };
   };
 }
