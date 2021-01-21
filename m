From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/libinput: use float for accelSpeed
Date: Thu, 21 Jan 2021 15:00:43 +0000
Message-ID: <110350.patch.bf52524cad44@nixpkgs.nixlore.dev>
In-Reply-To: <110350@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350/commits/bf52524cad449400dfe504ae9471560c40f49ec8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/hardware/libinput.nix | 11 +++++++----
 nixos/tests/libinput.nix                         |  2 +-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index 0379fc591efd..c9c9e7c8397f 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -7,6 +7,9 @@ let cfg = config.services.xserver.libinput;
 
     xorgBool = v: if v then "on" else "off";
 
+    # toString prints floats with hardcoded high precision
+    floatToString = f: builtins.toJSON f;
+
     mkConfigForDevice = deviceType: {
       dev = mkOption {
         type = types.nullOr types.str;
@@ -25,7 +28,7 @@ let cfg = config.services.xserver.libinput;
         example = "flat";
         description =
           ''
-            Sets  the pointer acceleration profile to the given profile.
+            Sets the pointer acceleration profile to the given profile.
             Permitted values are adaptive, flat.
             Not all devices support this option or all profiles.
             If a profile is unsupported, the default profile for this is used.
@@ -37,8 +40,8 @@ let cfg = config.services.xserver.libinput;
       };
 
       accelSpeed = mkOption {
-        type = types.nullOr types.str;
-        example = "-0.5";
+        type = types.nullOr types.float;
+        example = literalExample "-0.5";
         default = null;
         description = "Cursor acceleration (how fast speed increases from minSpeed to maxSpeed).";
       };
@@ -200,7 +203,7 @@ let cfg = config.services.xserver.libinput;
         MatchIs${matchIs} "${xorgBool true}"
         ${optionalString (cfg.${deviceType}.dev != null) ''MatchDevicePath "${cfg.${deviceType}.dev}"''}
         Option "AccelProfile" "${cfg.${deviceType}.accelProfile}"
-        ${optionalString (cfg.${deviceType}.accelSpeed != null) ''Option "AccelSpeed" "${cfg.${deviceType}.accelSpeed}"''}
+        ${optionalString (cfg.${deviceType}.accelSpeed != null) ''Option "AccelSpeed" "${floatToString cfg.${deviceType}.accelSpeed}"''}
         ${optionalString (cfg.${deviceType}.buttonMapping != null) ''Option "ButtonMapping" "${cfg.${deviceType}.buttonMapping}"''}
         ${optionalString (cfg.${deviceType}.calibrationMatrix != null) ''Option "CalibrationMatrix" "${cfg.${deviceType}.calibrationMatrix}"''}
         ${optionalString (cfg.${deviceType}.clickMethod != null) ''Option "ClickMethod" "${cfg.${deviceType}.clickMethod}"''}
diff --git a/nixos/tests/libinput.nix b/nixos/tests/libinput.nix
index 7c81e533d61c..ea0527ab2560 100644
--- a/nixos/tests/libinput.nix
+++ b/nixos/tests/libinput.nix
@@ -19,7 +19,7 @@ with lib;
         enable = true;
         mouse = {
           accelProfile = "flat";
-          accelSpeed = "-0.5";
+          accelSpeed = -0.5;
         };
       };
     };
