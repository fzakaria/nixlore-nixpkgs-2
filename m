From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] Added options for custom scripts
Date: Tue, 15 Jun 2021 20:03:24 +0000
Message-ID: <126987.patch.530f5a88cff5@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/530f5a88cff5a5b523dbe36a9e0c5252d696acef
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/notify-updates.nix | 56 +++++++++++++++++++++++---
 1 file changed, 51 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/notify-updates.nix b/nixos/modules/tasks/notify-updates.nix
index da73d3749aa2..819d436a9c2c 100644
--- a/nixos/modules/tasks/notify-updates.nix
+++ b/nixos/modules/tasks/notify-updates.nix
@@ -26,6 +26,42 @@ in {
           --list</literal> to see the current value).
         '';
       };
+
+      update-available-script = mkOption {
+        type = types.nullOr types.str;
+        default = ''
+          ${pkgs.libnotify}/bin/notify-send "Update Available" "Incoming git revision: $incoming\nCurrent git revision: $current"
+        '';
+        description = ''
+          Shell script to execute if an update is detected. Git revisions
+          for the current and incoming systems are stored in the environment
+          variables $current and $incoming (respectfully).
+        '';
+      };
+
+      up-to-date-script = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = ''
+          ${pks.libnotify}/bin/notify-send "System up to date"
+        '';
+        description = ''
+          Shell script to execute if no update is detected. The git revision
+          for the current system is stored in environment variable $current.
+        '';
+      };
+
+      error-script = mkOption {
+        type = types.nullOr types.str;
+        default = ''
+          ${pkgs.libnotify}/bin/notify-send "Error occured while checking for updates." "$error"
+        '';
+        description = ''
+          Shell script to execute if an error occurs while attempting
+          to retrieve updated value. The environment variable $error
+          contains the error produced.
+        '';
+      };
     };
   };
 
@@ -42,17 +78,27 @@ in {
         inherit (config.environment.sessionVariables) NIX_PATH;
       };
 
-      path = with pkgs; [ coreutils curl libnotify ];
+      path = with pkgs; [ coreutils curl gnused ];
 
       script = ''
         current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
         length=$(echo -n $current | wc -c)
 
-        incoming=$(curl -L ${cfg.channel}/git-revision)
-        incoming=$(echo -n $incoming | cut -c 1-$length)
+        incoming=$(curl -N -L ${cfg.channel}/git-revision | cut -c 1-$length 2>&1)
+        unset length
 
-        if ! [ $incoming = $current ]; then
-          notify-send "Update Available" "Incoming git revision: $incoming\nCurrent git revision: $current"
+        if [ $? -eq 0 ]; then
+          if ! [ $incoming = $current ]; then
+            ${cfg.update-available-script}
+          else
+            unset incoming
+            ${cfg.up-to-date-script}
+          fi
+        else
+          error=$incoming
+          unset current
+          unset incoming
+          ${cfg.error-script}
         fi
       '';
     };
