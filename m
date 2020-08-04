From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] borgbackup: Remove some duplicate code
Date: Tue, 04 Aug 2020 22:15:36 +0000
Message-ID: <94685.patch.7fed1a9b7d21@nixpkgs.nixlore.dev>
In-Reply-To: <94685@nixpkgs.nixlore.dev>
References: <94685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94685/commits/7fed1a9b7d215a43e3a5cc2b3afb33e9af2a6218
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 30 +++++++-------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 79dff6400f59..ca1c920d6e0e 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -41,26 +41,16 @@ let
         $extraInitArgs
       ${cfg.postInit}
     fi
-  '' + (
-    if (cfg.paths == [ "-" ]) then
-      ''
-        ${cfg.backupCommand} | borg create $extraArgs \
-          --compression ${cfg.compression} \
-          --exclude-from ${mkExcludeFile cfg} \
-          $extraCreateArgs \
-          "::$archiveName$archiveSuffix" \
-          -
-      ''
-    else
-      ''
-        borg create $extraArgs \
-          --compression ${cfg.compression} \
-          --exclude-from ${mkExcludeFile cfg} \
-          $extraCreateArgs \
-          "::$archiveName$archiveSuffix" \
-          ${escapeShellArgs cfg.paths}
-      ''
-    ) + optionalString cfg.appendFailedSuffix ''
+  '' + optionalString (cfg.backupCommand != null) ''
+    ${cfg.backupCommand} | \
+  '' + ''
+    borg create $extraArgs \
+      --compression ${cfg.compression} \
+      --exclude-from ${mkExcludeFile cfg} \
+      $extraCreateArgs \
+      "::$archiveName$archiveSuffix" \
+      ${escapeShellArgs cfg.paths}
+  '' + optionalString cfg.appendFailedSuffix ''
     borg rename $extraArgs \
       "::$archiveName$archiveSuffix" "$archiveName"
   '' + ''
