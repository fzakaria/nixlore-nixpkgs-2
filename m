From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] Added titles and fixed handling of failures
Date: Tue, 15 Jun 2021 20:03:30 +0000
Message-ID: <126987.patch.9cad2a34ca49@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/9cad2a34ca497c7d5c497386572ab736d37b5fdc
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/check-updates.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/system/check-updates.nix b/nixos/modules/services/system/check-updates.nix
index db5ff6c80fb5..bb5e3e8ba10a 100644
--- a/nixos/modules/services/system/check-updates.nix
+++ b/nixos/modules/services/system/check-updates.nix
@@ -30,7 +30,7 @@ in {
       update-available-script = mkOption {
         type = types.nullOr types.str;
         default = ''
-          ${pkgs.libnotify}/bin/notify-send "Update Available" "Incoming git revision: $incoming\nCurrent git revision: $current"
+          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" "Update Available" "Incoming git revision: $incoming\nCurrent git revision: $current"
         '';
         description = ''
           Shell script to execute if an update is detected. Git revisions
@@ -43,7 +43,7 @@ in {
         type = types.nullOr types.str;
         default = null;
         example = ''
-          ${pkgs.libnotify}/bin/notify-send "System up to date"
+          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" "System up to date"
         '';
         description = ''
           Shell script to execute if no update is detected. The git revision
@@ -54,7 +54,7 @@ in {
       error-script = mkOption {
         type = types.nullOr types.str;
         default = ''
-          ${pkgs.libnotify}/bin/notify-send "Error occured while checking for updates." "$error"
+          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" "Error occured while checking for updates." "$error"
         '';
         description = ''
           Shell script to execute if an error occurs while attempting
@@ -82,12 +82,12 @@ in {
 
       script = ''
         current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
-        length=$(echo -n $current | wc -c)
 
-        incoming=$(curl -N -L ${cfg.channel}/git-revision | cut -c 1-$length 2>&1)
-        unset length
+        if incoming=$(curl -sSNL ${cfg.channel}/git-revision 2>&1) ; then
+          length=$(echo -n $current | wc -c)
+          incoming=$(echo -n $incoming | cut -c 1-$length)
+          unset length
 
-        if [ $? -eq 0 ]; then
           if ! [ $incoming = $current ]; then
             ${cfg.update-available-script}
           else
