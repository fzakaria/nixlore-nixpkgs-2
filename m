From: "Arthur Outhenin-Chalandre" <arthur.outhenin-chalandre@proton.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/display-managers: add option to disable starting graphical-session
Date: Tue, 28 Feb 2023 00:21:21 +0000
Message-ID: <218716.patch.b6b758d4f2d0@nixpkgs.nixlore.dev>
In-Reply-To: <218716@nixpkgs.nixlore.dev>
References: <218716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218716/commits/b6b758d4f2d021ae6672f5fe4796144a63a39c6b
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new option to allow to disable starting the
graphical-session.target automatically. This might be useful to disable to
let the window manager starting the session itself rather than letting the
display manager doing it before the window manager is actually started.
Setting this to false can fix issues with systemd services starting too early
on Wayland.

Co-Authored-By: Nicolas Berbiche <nicolas@normie.dev>
Signed-off-by: Arthur Outhenin-Chalandre <arthur.outhenin-chalandre@proton.ch>
---
 .../services/x11/display-managers/default.nix   | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 995ecd231c43..08f82737a83a 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -90,8 +90,10 @@ let
 
       ${cfg.displayManager.sessionCommands}
 
-      # Start systemd user services for graphical sessions
-      /run/current-system/systemd/bin/systemctl --user start graphical-session.target
+      ${optionalString (cfg.displayManager.job.startGraphicalSession) ''
+        # Start systemd user services for graphical sessions
+        /run/current-system/systemd/bin/systemctl --user start graphical-session.target
+      ''}
 
       # Allow the user to setup a custom session type.
       if test -x ~/.xsession; then
@@ -306,6 +308,17 @@ in
 
       job = {
 
+        startGraphicalSession = mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc ''
+            Whether the display manager should start graphical-session.target automatically.
+            This might be useful to disable to let the window manager starting the session itself
+            rather than letting the display manager doing it before the window manager is actually started.
+            Setting this to false can fix issues with systemd services starting too early on Wayland.
+          '';
+        };
+
         preStart = mkOption {
           type = types.lines;
           default = "";
