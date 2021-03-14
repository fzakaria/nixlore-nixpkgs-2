From: "Greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] promtail: add supplementary groups option
Date: Sun, 14 Mar 2021 16:37:34 +0000
Message-ID: <116327.patch.495b9ee02e1c@nixpkgs.nixlore.dev>
In-Reply-To: <116327@nixpkgs.nixlore.dev>
References: <116327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116327/commits/495b9ee02e1c1a8839c303bf6a68b8ed6ddb5f09
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/promtail.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
index 19b12daa4152..fbed421b8a08 100644
--- a/nixos/modules/services/logging/promtail.nix
+++ b/nixos/modules/services/logging/promtail.nix
@@ -28,6 +28,16 @@ in {
         which get escaped and are then passed to Loki.
       '';
     };
+
+    supplementaryGroups = mkOption {
+      type = listOf str;
+      default = [ ];
+      example = [ "nginx" ];
+      description = ''
+        Supplementary groups passed to promtail service,
+        this may be necessary to grant promtail access to other user's log files.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -70,10 +80,12 @@ in {
         MemoryDenyWriteExecute = true;
         PrivateUsers = true;
 
-        SupplementaryGroups = lib.optional (allowSystemdJournal) "systemd-journal";
-      } // (optionalAttrs (!pkgs.stdenv.isAarch64) { # FIXME: figure out why this breaks on aarch64
-        SystemCallFilter = "@system-service";
-      });
+        SupplementaryGroups = cfg.supplementaryGroups
+          ++ lib.optional (allowSystemdJournal) "systemd-journal";
+      } // (optionalAttrs
+        (!pkgs.stdenv.isAarch64) { # FIXME: figure out why this breaks on aarch64
+          SystemCallFilter = "@system-service";
+        });
     };
 
     users.groups.promtail = {};
