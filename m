From: "Echo Nolan" <echo@echonolan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Formatting suggestions from code review
Date: Sun, 15 Nov 2020 02:33:27 +0000
Message-ID: <103857.patch.00a95ba45123@nixpkgs.nixlore.dev>
In-Reply-To: <103857@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857/commits/00a95ba4512323c7e5f050eac69796ca647ef0e0
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 nixos/modules/services/x11/xidlehook.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
index 3fc287c82845..64da07e56bb8 100644
--- a/nixos/modules/services/x11/xidlehook.nix
+++ b/nixos/modules/services/x11/xidlehook.nix
@@ -32,14 +32,16 @@ in
         };
 
         timerPkgs = mkOption {
-          default = with pkgs; [xorg.xrandr gawk i3lock-fancy-rapid];
+          default = with pkgs; [ xorg.xrandr gawk i3lock-fancy-rapid ];
           description = "Packages added to PATH for the timer commands.";
         };
 
         timers = mkOption {
-          default = let brightnessCmd = tgt:
-            "xrandr --output $(xrandr | awk '/ connected/{print $1}') --brightness ${toString tgt} ; " +
-            "echo brightness ${toString tgt}"; in
+          default = let 
+             brightnessCmd = tgt:
+               "xrandr --output $(xrandr | awk '/ connected/{print $1}') --brightness ${toString tgt} ; " +
+               "echo brightness ${toString tgt}";
+          in
           [
             {
               seconds = 5*60-5;
@@ -52,10 +54,10 @@ in
             }
           ];
           description = ''
-            List of commands to run after the screen has been idle for a given \
-            amount of time. N.B. times are cumulative here - in the example \
-            below the first command runs after the screen is idle for 60 \
-            seconds and the second command runs after the screen has been idle \
+            List of commands to run after the screen has been idle for a given
+            amount of time. N.B. times are cumulative here - in the example
+            below the first command runs after the screen is idle for 60
+            seconds and the second command runs after the screen has been idle
             for 70 seconds.
           '';
 
@@ -78,8 +80,8 @@ in
                 canceller = mkOption {
                   type = str;
                   description = ''
-                    The canceller is what is invoked when the user becomes \
-                    active after the timer has gone off, but before the next \
+                    The canceller is what is invoked when the user becomes
+                    active after the timer has gone off, but before the next
                     timer (if any). Pass an empty string to not have one.
                   '';
                   default = "";
