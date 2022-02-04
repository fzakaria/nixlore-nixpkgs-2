From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/xserver: move gpu logic into it's own module
Date: Fri, 04 Feb 2022 05:11:37 +0000
Message-ID: <158079.patch.de4a4922bece@nixpkgs.nixlore.dev>
In-Reply-To: <158079@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079/commits/de4a4922bece0615d383fde55ce597c0dbaa12fd
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/gpu.nix         | 50 ++++++++++++++++++++++++++
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/services/x11/xserver.nix | 50 ++++----------------------
 3 files changed, 58 insertions(+), 43 deletions(-)
 create mode 100644 nixos/modules/hardware/gpu.nix

diff --git a/nixos/modules/hardware/gpu.nix b/nixos/modules/hardware/gpu.nix
new file mode 100644
index 000000000000..b37f318b98ea
--- /dev/null
+++ b/nixos/modules/hardware/gpu.nix
@@ -0,0 +1,50 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  # Abbreviations.
+  cfg = config.hardware.gpu;
+
+in {
+
+  options.hardware.gpu = {
+    enable = mkEnableOption (lib.mdDoc "Enable hardware drivers");
+
+    drivers = mkOption {
+      type = types.listOf types.str;
+      default = [ "amdgpu" "radeon" "nouveau" "modesetting" "fbdev" ];
+      example = [
+        "nvidia" "nvidiaLegacy390" "nvidiaLegacy340" "nvidiaLegacy304"
+        "amdgpu-pro"
+      ];
+      # TODO(@oxij): think how to easily add the rest, like those nvidia things
+      relatedPackages = concatLists
+        (mapAttrsToList (n: v:
+        optional (hasPrefix "xf86video" n) {
+        path  = [ "xorg" n ];
+        title = removePrefix "xf86video" n;
+      }) pkgs.xorg);
+      description = ''
+        The names of the video drivers the configuration
+        supports. They will be tried in order until one that
+        supports your card is found.
+        Don't combine those with "incompatible" OpenGL implementations,
+        e.g. free ones (mesa-based) with proprietary ones.
+
+        For unfree "nvidia*", the supported GPU lists are on
+        https://www.nvidia.com/object/unix.html
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    hardware.drivers.enable = true;
+
+  };
+
+}
+
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 73cd9827c70b..f5bd5c2cfcdf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -53,6 +53,7 @@
   ./hardware/device-tree.nix
   ./hardware/drivers.nix
   ./hardware/gkraken.nix
+  ./hardware/gpu.nix
   ./hardware/flirc.nix
   ./hardware/gpgsmartcards.nix
   ./hardware/i2c.nix
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 83a71dcf23e0..45674a86fba6 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -6,10 +6,10 @@ let
 
   # Abbreviations.
   cfg = config.services.xserver;
+  gpuCfg = config.hardware.gpu;
   xorg = pkgs.xorg;
 
 
-  # Map video driver names to driver packages. FIXME: move into card-specific modules.
   knownVideoDrivers = {
     # Alias so people can keep using "virtualbox" instead of "vboxvideo".
     virtualbox = { modules = [ xorg.xf86videovboxvideo ]; driverName = "vboxvideo"; };
@@ -155,6 +155,9 @@ in
         "Use services.xserver.fontPath instead of useXFS")
       (mkRemovedOptionModule [ "services" "xserver" "useGlamor" ]
         "Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.")
+      (mkRemovedOptionModule ["services" "xserver" "videoDriver" ]
+        "Use hardware.gpu.drivers instead")
+      (mkRenamedOptionModule [ "services" "xserver" "videoDrivers" ] [ "hardware" "gpu" "drivers" ])
     ];
 
 
@@ -254,43 +257,6 @@ in
         '';
       };
 
-      videoDrivers = mkOption {
-        type = types.listOf types.str;
-        default = [ "amdgpu" "radeon" "nouveau" "modesetting" "fbdev" ];
-        example = [
-          "nvidia" "nvidiaLegacy390" "nvidiaLegacy340" "nvidiaLegacy304"
-          "amdgpu-pro"
-        ];
-        # TODO(@oxij): think how to easily add the rest, like those nvidia things
-        relatedPackages = concatLists
-          (mapAttrsToList (n: v:
-            optional (hasPrefix "xf86video" n) {
-              path  = [ "xorg" n ];
-              title = removePrefix "xf86video" n;
-            }) pkgs.xorg);
-        description = lib.mdDoc ''
-          The names of the video drivers the configuration
-          supports. They will be tried in order until one that
-          supports your card is found.
-          Don't combine those with "incompatible" OpenGL implementations,
-          e.g. free ones (mesa-based) with proprietary ones.
-
-          For unfree "nvidia*", the supported GPU lists are on
-          https://www.nvidia.com/object/unix.html
-        '';
-      };
-
-      videoDriver = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = "i810";
-        description = lib.mdDoc ''
-          The name of the video driver for your graphics card.  This
-          option is obsolete; please set the
-          {option}`services.xserver.videoDrivers` instead.
-        '';
-      };
-
       drivers = mkOption {
         type = types.listOf types.attrs;
         internal = true;
@@ -604,12 +570,10 @@ in
                     || dmConf.lightdm.enable);
       in mkIf (noDmUsed) (mkDefault false);
 
-    hardware.opengl.enable = mkDefault true;
-
-    services.xserver.videoDrivers = mkIf (cfg.videoDriver != null) [ cfg.videoDriver ];
+    hardware.drivers.enable = mkDefault true;
 
     # FIXME: somehow check for unknown driver names.
-    services.xserver.drivers = flip concatMap cfg.videoDrivers (name:
+    services.xserver.drivers = flip concatMap gpuCfg.drivers (name:
       let driver =
         attrByPath [name]
           (if xorg ? ${"xf86video" + name}
@@ -698,7 +662,7 @@ in
         restartIfChanged = false;
 
         environment =
-          optionalAttrs config.hardware.opengl.setLdLibraryPath
+          optionalAttrs config.hardware.drivers.setLdLibraryPath
             { LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.addOpenGLRunpath.driverLink ]; }
           // cfg.displayManager.job.environment;
 
