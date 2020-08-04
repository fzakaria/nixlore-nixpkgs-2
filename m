From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] borgbackup: Allow backup of data streams
Date: Tue, 04 Aug 2020 22:15:34 +0000
Message-ID: <94685.patch.cc548984184e@nixpkgs.nixlore.dev>
In-Reply-To: <94685@nixpkgs.nixlore.dev>
References: <94685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94685/commits/cc548984184e82f3de7b1cd0b6e0ca58a3a96eac
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 38 +++++++++++++++-----
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index be661b201f0d..ad3a8b15fa33 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -41,14 +41,26 @@ let
         $extraInitArgs
       ${cfg.postInit}
     fi
-  '' + ''
-    borg create $extraArgs \
-      --compression ${cfg.compression} \
-      --exclude-from ${mkExcludeFile cfg} \
-      $extraCreateArgs \
-      "::$archiveName$archiveSuffix" \
-      ${escapeShellArgs cfg.paths}
-  '' + optionalString cfg.appendFailedSuffix ''
+  '' + (
+    if (cfg.paths == [ "-" ]) then
+      ''
+        ${cfg.backupCommand} | borg create $extraArgs \
+          --compression ${cfg.compression} \
+          --exclude-from ${mkExcludeFile cfg} \
+          $extraCreateArgs \
+          "::$archiveName$archiveSuffix" \
+          -
+      ''
+    else
+      ''
+        borg create $extraArgs \
+          --compression ${cfg.compression} \
+          --exclude-from ${mkExcludeFile cfg} \
+          $extraCreateArgs \
+          "::$archiveName$archiveSuffix" \
+          ${escapeShellArgs cfg.paths}
+      ''
+    ) + optionalString cfg.appendFailedSuffix ''
     borg rename $extraArgs \
       "::$archiveName$archiveSuffix" "$archiveName"
   '' + ''
@@ -243,6 +255,16 @@ in {
             example = "/home/user";
           };
 
+          backupCommand = mkOption {
+            type = types.str;
+            description = ''
+              Backup the stdout of this program instead of filesystem paths.
+              You must set <option>paths</option> to <literal>-</literal>
+              to use this option.
+            '';
+            example = "/path/to/createZFSsend.sh";
+          };
+
           repo = mkOption {
             type = types.str;
             description = "Remote or local repository to back up to.";
