From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lutris: fix xrandr usage
Date: Wed, 18 Nov 2020 18:43:21 +0000
Message-ID: <104198.patch.2c7035ef09b6@nixpkgs.nixlore.dev>
In-Reply-To: <104198@nixpkgs.nixlore.dev>
References: <104198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104198/commits/2c7035ef09b6f5ae87e07a43e8228be173807be8
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/lutris/0001-patch-xrandr-usage.patch | 52 +++++++++++++++++++
 pkgs/applications/misc/lutris/default.nix     | 10 +++-
 2 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/lutris/0001-patch-xrandr-usage.patch

diff --git a/pkgs/applications/misc/lutris/0001-patch-xrandr-usage.patch b/pkgs/applications/misc/lutris/0001-patch-xrandr-usage.patch
new file mode 100644
index 000000000000..ad2a05906523
--- /dev/null
+++ b/pkgs/applications/misc/lutris/0001-patch-xrandr-usage.patch
@@ -0,0 +1,52 @@
+From 507abde20b8c6ca6fa360554b95dd0787ab01fb1 Mon Sep 17 00:00:00 2001
+From: Jonathan Ringer <jonringer117@gmail.com>
+Date: Wed, 18 Nov 2020 10:37:19 -0800
+Subject: [PATCH] patch xrandr usage
+
+---
+ lutris/util/graphics/xrandr.py | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/lutris/util/graphics/xrandr.py b/lutris/util/graphics/xrandr.py
+index cb5ff8a..adf7104 100644
+--- a/lutris/util/graphics/xrandr.py
++++ b/lutris/util/graphics/xrandr.py
+@@ -14,7 +14,7 @@ def _get_vidmodes():
+     """Return video modes from XrandR"""
+     logger.debug("Retrieving video modes from XrandR")
+     try:
+-        xrandr_output = subprocess.check_output(["xrandr"])
++        xrandr_output = subprocess.check_output(["@xrandr@"])
+     except subprocess.CalledProcessError as ex:
+         logger.error("Unable to read xrandr: %s", ex)
+         return ""
+@@ -83,7 +83,7 @@ def turn_off_except(display):
+     for output in get_outputs():
+         if output.name != display:
+             logger.info("Turning off %s", output[0])
+-            subprocess.Popen(["xrandr", "--output", output.name, "--off"])
++            subprocess.Popen(["@xrandr@", "--output", output.name, "--off"])
+ 
+ 
+ def get_resolutions():
+@@ -118,7 +118,7 @@ def change_resolution(resolution):
+             logger.warning("Resolution %s doesn't exist.", resolution)
+         else:
+             logger.info("Changing resolution to %s", resolution)
+-            subprocess.Popen(["xrandr", "-s", resolution])
++            subprocess.Popen(["@xrandr@", "-s", resolution])
+     else:
+         for display in resolution:
+             logger.debug("Switching to %s on %s", display.mode, display.name)
+@@ -135,7 +135,7 @@ def change_resolution(resolution):
+             logger.info("Switching resolution of %s to %s", display.name, display.mode)
+             subprocess.Popen(
+                 [
+-                    "xrandr",
++                    "@xrandr@",
+                     "--output",
+                     display.name,
+                     "--mode",
+-- 
+2.28.0
+
diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index b3a68cffeff1..d2b70b518806 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonApplication, lib, fetchFromGitHub, fetchpatch
+{ buildPythonApplication, lib, fetchFromGitHub, fetchpatch, substituteAll
 
 # build inputs
 , atk
@@ -56,6 +56,7 @@ let
     wine
     fluidsynth
     xorgserver
+    xorg.xrandr
     xorg.setxkbmap
     xorg.xkbcomp
   ];
@@ -93,6 +94,13 @@ in buildPythonApplication rec {
     webkitgtk
   ] ++ gstDeps;
 
+  patches = [
+    (substituteAll  {
+      src = ./0001-patch-xrandr-usage.patch;
+      xrandr = "${xorg.xrandr}/bin/xrandr";
+    })
+  ];
+
   propagatedBuildInputs = [
     evdev distro pyyaml pygobject3 requests pillow dbus-python keyring
   ];
