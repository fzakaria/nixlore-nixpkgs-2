From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/modules/sway: Add cap_sys_nice by default
Date: Mon, 26 Dec 2022 16:35:52 +0000
Message-ID: <207842.patch.4ecd21c00aed@nixpkgs.nixlore.dev>
In-Reply-To: <207842@nixpkgs.nixlore.dev>
References: <207842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207842/commits/4ecd21c00aedbaa8813b940d43ce4e6a3f6de53b
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The capability `CAP_SYS_NICE` can be set since Sway 1.8 to improve
scheduling: https://github.com/swaywm/sway/pull/6994

This is optional but we decided to enable it by default as it is useful.
It has some security implications though (but the capabilities are only
for the Sway process itself since we don't make them inheritable).
The definition of `CAP_SYS_NICE` from capabilities(7):
```
* Lower the process nice value (nice(2), setpriority(2)) and change the
  nice value for arbitrary processes;
* set real-time scheduling policies for calling process, and set
  scheduling policies and priorities for arbitrary processes
  (sched_setscheduler(2), sched_setparam(2), sched_setattr(2));
* set CPU affinity for arbitrary processes (sched_setaffinity(2));
* set I/O scheduling class and priority for arbitrary processes
  (ioprio_set(2));
* apply migrate_pages(2) to arbitrary processes and allow processes to
  be migrated to arbitrary nodes;
* apply move_pages(2) to arbitrary processes;
* use the MPOL_MF_MOVE_ALL flag with mbind(2) and move_pages(2).
```

This should help avoiding some stuttering as well as the "your
compositor is too slow" warnings from libinput.
---
 nixos/modules/programs/sway.nix                    | 14 ++++++++++++--
 pkgs/applications/window-managers/sway/wrapper.nix |  7 +++++--
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index b0a766dd055f..f7ace1e208fb 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -32,6 +32,7 @@ let
     withBaseWrapper = cfg.wrapperFeatures.base;
     withGtkWrapper = cfg.wrapperFeatures.gtk;
     isNixOS = true;
+    useSetcapWrapper = true;
   };
 in {
   options.programs.sway = {
@@ -133,8 +134,17 @@ in {
         '';
       };
     };
-    security.polkit.enable = true;
-    security.pam.services.swaylock = {};
+    security = {
+      wrappers.sway = {
+        program = "sway-setcap";
+        source = "${swayPackage.unwrapped}/bin/sway";
+        capabilities = "cap_sys_nice+ep";
+        owner = "root";
+        group = "root";
+      };
+      polkit.enable = true;
+      pam.services.swaylock = {};
+    };
     hardware.opengl.enable = mkDefault true;
     fonts.enableDefaultFonts = mkDefault true;
     programs.dconf.enable = mkDefault true;
diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
index 42384fa06ae2..8f2a8e66054a 100644
--- a/pkgs/applications/window-managers/sway/wrapper.nix
+++ b/pkgs/applications/window-managers/sway/wrapper.nix
@@ -7,6 +7,7 @@
 # Used by the NixOS module:
 , isNixOS ? false
 
+, useSetcapWrapper ? false
 , enableXWayland ? true
 , dbusSupport ? true
 }:
@@ -17,6 +18,7 @@ with lib;
 
 let
   sway = sway-unwrapped.override { inherit isNixOS enableXWayland; };
+  swayBinary = if useSetcapWrapper then "sway-setcap" else "${sway}/bin/sway";
   baseWrapper = writeShellScriptBin "sway" ''
      set -o errexit
      if [ ! "$_SWAY_WRAPPER_ALREADY_EXECUTED" ]; then
@@ -26,9 +28,9 @@ let
      fi
      if [ "$DBUS_SESSION_BUS_ADDRESS" ]; then
        export DBUS_SESSION_BUS_ADDRESS
-       exec ${sway}/bin/sway "$@"
+       exec ${swayBinary} "$@"
      else
-       exec ${if !dbusSupport then "" else "${dbus}/bin/dbus-run-session"} ${sway}/bin/sway "$@"
+       exec ${if !dbusSupport then "" else "${dbus}/bin/dbus-run-session"} ${swayBinary} "$@"
      fi
    '';
 in symlinkJoin {
@@ -55,6 +57,7 @@ in symlinkJoin {
   '';
 
   passthru = {
+    unwrapped = sway;
     inherit (sway.passthru) tests;
     providedSessions = [ "sway" ];
   };
