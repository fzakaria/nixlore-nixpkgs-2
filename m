From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/opengl: move to hardware.drivers
Date: Fri, 04 Feb 2022 05:11:36 +0000
Message-ID: <158079.patch.b1d7bdafa748@nixpkgs.nixlore.dev>
In-Reply-To: <158079@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079/commits/b1d7bdafa748d0f5fcaa647a65f1d592379869a3
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/drivers.nix | 135 +++++++++++++++++++++++++
 nixos/modules/hardware/opengl.nix  | 157 -----------------------------
 nixos/modules/module-list.nix      |   2 +-
 nixos/modules/programs/steam.nix   |   4 +-
 4 files changed, 138 insertions(+), 160 deletions(-)
 create mode 100644 nixos/modules/hardware/drivers.nix
 delete mode 100644 nixos/modules/hardware/opengl.nix

diff --git a/nixos/modules/hardware/drivers.nix b/nixos/modules/hardware/drivers.nix
new file mode 100644
index 000000000000..eb47435d1b68
--- /dev/null
+++ b/nixos/modules/hardware/drivers.nix
@@ -0,0 +1,135 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.hardware.drivers;
+
+  kernelPackages = config.boot.kernelPackages;
+
+  videoDrivers = config.services.xserver.videoDrivers;
+
+  drivers = pkgs.buildEnv {
+    name = "hardware-drivers";
+    paths = cfg.packages;
+  };
+
+  drivers32 = pkgs.buildEnv {
+    name = "hardware-drivers-32bit";
+    paths = cfg.packages32;
+  };
+
+in
+
+{
+
+  imports = [
+    (mkRenamedOptionModule [ "hardware" "opengl" "enable" ] [ "hardware" "drivers" "enable" ])
+    (mkRenamedOptionModule [ "hardware" "opengl" "package" ] [ "hardware" "drivers" "packages" ])
+    (mkRenamedOptionModule [ "hardware" "opengl" "extraPackage" ] [ "hardware" "drivers" "packages" ])
+    (mkRenamedOptionModule [ "hardware" "opengl" "driSupport32Bit" ] [ "hardware" "drivers" "enable32bit" ])
+    (mkRenamedOptionModule [ "services" "xserver" "vaapiDrivers" ] [ "hardware" "drivers" "packages" ])
+    (mkRemovedOptionModule [ "hardware" "opengl" "s3tcSupport" ] ''
+      S3TC support is now always enabled in Mesa.
+    '')
+    (mkRemovedOptionModule [ "hardware" "opengl" "driSupport" ] ''
+      dri support is now always enabled in Mesa.
+    '')
+  ];
+
+  options = {
+
+    hardware.drivers = {
+      enable = mkOption {
+        description = lib.mdDoc ''
+          Whether to enable hardware drivers. This will include GPU and other
+          hardware acceleration libraries. This is a requirement in X11 systems,
+          as well as for Wayland compositors like sway and Weston. It is enabled by default
+          by the corresponding modules, so you do not usually have to
+          set it yourself, only if there is no module for your wayland
+          compositor of choice. See services.xserver.enable and
+          programs.sway.enable.
+        '';
+        type = types.bool;
+        default = false;
+      };
+
+      enable32bit = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          On 64-bit systems, whether to include 32bit versions of drivers.
+          Most useful for `wine` and downstream packages.
+        '';
+      };
+
+      packages = mkOption {
+        type = types.listOf types.package;
+        example = literalExpression "with pkgs; [ vaapiIntel libvdpau-va-gl vaapiVdpau intel-ocl ]";
+        description = lib.mdDoc ''
+          Hardware acceleration drivers.
+        '';
+      };
+
+      packages32 = mkOption {
+        type = types.listOf types.package;
+        example = literalExpression "with pkgs.pkgsi686Linux; [ vaapiIntel libvdpau-va-gl vaapiVdpau ]";
+        description = lib.mdDoc ''
+          32 bit hardware acceleration drivers.
+        '';
+      };
+
+      setLdLibraryPath = mkOption {
+        type = types.bool;
+        internal = true;
+        default = false;
+        description = lib.mdDoc ''
+          Whether the `LD_LIBRARY_PATH` environment variable
+          should be set to the locations of driver libraries. Drivers which
+          rely on overriding libraries should set this to true. Drivers which
+          support `libglvnd` and other dispatch libraries
+          instead of overriding libraries should not set this.
+        '';
+      };
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    assertions = [
+      { assertion = cfg.enable32bit -> pkgs.stdenv.isx86_64;
+        message = "Option enable32bit only makes sense on a 64-bit system.";
+      }
+      { assertion = cfg.enable32bit -> (config.boot.kernelPackages.kernel.features.ia32Emulation or false);
+        message = "Option enable32bit requires a kernel that supports 32bit emulation";
+      }
+    ];
+
+    # retain opengl-driver symlinks for backwards compatibility
+    systemd.tmpfiles.rules = [
+      "L+ /run/current-system/drivers - - - - ${drivers}"
+      "L+ /run/opengl-driver - - - - hardware-drivers"
+    ] ++ (if pkgs.stdenv.isi686 then [
+      "L+ /run/current-system/drivers-32 - - - - hardware-drivers"
+      "L+ /run/opengl-driver-32 - - - - hardware-drivers"
+    ] else if cfg.enable32bit then [
+      "L+ /run/current-system/drivers-32 - - - - ${drivers32}"
+      "L+ /run/opengl-driver-32 - - - - ${drivers32}"
+    ] else [
+      "r /run/opengl-driver-32"
+      "r /run/current-system/drivers-32"
+    ]);
+
+    environment.sessionVariables.LD_LIBRARY_PATH = mkIf cfg.setLdLibraryPath (
+      [ "/run/current-system/drivers/lib" ]
+      ++ optional cfg.enable32bit "/run/current-system/drivers-32/lib"
+    );
+
+    hardware.drivers.packages = mkDefault [ pkgs.mesa.drivers ];
+    hardware.drivers.packages32 = mkDefault [ pkgs.pkgsi686Linux.mesa.drivers ];
+
+    boot.extraModulePackages = optional (elem "virtualbox" videoDrivers) kernelPackages.virtualboxGuestAdditions;
+  };
+}
diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
deleted file mode 100644
index 5a5d88d9a4e0..000000000000
--- a/nixos/modules/hardware/opengl.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  cfg = config.hardware.opengl;
-
-  kernelPackages = config.boot.kernelPackages;
-
-  videoDrivers = config.services.xserver.videoDrivers;
-
-  package = pkgs.buildEnv {
-    name = "opengl-drivers";
-    paths = [ cfg.package ] ++ cfg.extraPackages;
-  };
-
-  package32 = pkgs.buildEnv {
-    name = "opengl-drivers-32bit";
-    paths = [ cfg.package32 ] ++ cfg.extraPackages32;
-  };
-
-in
-
-{
-
-  imports = [
-    (mkRenamedOptionModule [ "services" "xserver" "vaapiDrivers" ] [ "hardware" "opengl" "extraPackages" ])
-    (mkRemovedOptionModule [ "hardware" "opengl" "s3tcSupport" ] ''
-      S3TC support is now always enabled in Mesa.
-    '')
-  ];
-
-  options = {
-
-    hardware.opengl = {
-      enable = mkOption {
-        description = lib.mdDoc ''
-          Whether to enable OpenGL drivers. This is needed to enable
-          OpenGL support in X11 systems, as well as for Wayland compositors
-          like sway and Weston. It is enabled by default
-          by the corresponding modules, so you do not usually have to
-          set it yourself, only if there is no module for your wayland
-          compositor of choice. See services.xserver.enable and
-          programs.sway.enable.
-        '';
-        type = types.bool;
-        default = false;
-      };
-
-      driSupport = mkOption {
-        type = types.bool;
-        default = true;
-        description = lib.mdDoc ''
-          Whether to enable accelerated OpenGL rendering through the
-          Direct Rendering Interface (DRI).
-        '';
-      };
-
-      driSupport32Bit = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          On 64-bit systems, whether to support Direct Rendering for
-          32-bit applications (such as Wine).  This is currently only
-          supported for the `nvidia` as well as
-          `Mesa`.
-        '';
-      };
-
-      package = mkOption {
-        type = types.package;
-        internal = true;
-        description = lib.mdDoc ''
-          The package that provides the OpenGL implementation.
-        '';
-      };
-
-      package32 = mkOption {
-        type = types.package;
-        internal = true;
-        description = lib.mdDoc ''
-          The package that provides the 32-bit OpenGL implementation on
-          64-bit systems. Used when {option}`driSupport32Bit` is
-          set.
-        '';
-      };
-
-      extraPackages = mkOption {
-        type = types.listOf types.package;
-        default = [];
-        example = literalExpression "with pkgs; [ vaapiIntel libvdpau-va-gl vaapiVdpau intel-ocl ]";
-        description = lib.mdDoc ''
-          Additional packages to add to OpenGL drivers. This can be used
-          to add OpenCL drivers, VA-API/VDPAU drivers etc.
-        '';
-      };
-
-      extraPackages32 = mkOption {
-        type = types.listOf types.package;
-        default = [];
-        example = literalExpression "with pkgs.pkgsi686Linux; [ vaapiIntel libvdpau-va-gl vaapiVdpau ]";
-        description = lib.mdDoc ''
-          Additional packages to add to 32-bit OpenGL drivers on
-          64-bit systems. Used when {option}`driSupport32Bit` is
-          set. This can be used to add OpenCL drivers, VA-API/VDPAU drivers etc.
-        '';
-      };
-
-      setLdLibraryPath = mkOption {
-        type = types.bool;
-        internal = true;
-        default = false;
-        description = lib.mdDoc ''
-          Whether the `LD_LIBRARY_PATH` environment variable
-          should be set to the locations of driver libraries. Drivers which
-          rely on overriding libraries should set this to true. Drivers which
-          support `libglvnd` and other dispatch libraries
-          instead of overriding libraries should not set this.
-        '';
-      };
-    };
-
-  };
-
-  config = mkIf cfg.enable {
-
-    assertions = [
-      { assertion = cfg.driSupport32Bit -> pkgs.stdenv.isx86_64;
-        message = "Option driSupport32Bit only makes sense on a 64-bit system.";
-      }
-      { assertion = cfg.driSupport32Bit -> (config.boot.kernelPackages.kernel.features.ia32Emulation or false);
-        message = "Option driSupport32Bit requires a kernel that supports 32bit emulation";
-      }
-    ];
-
-    systemd.tmpfiles.rules = [
-      "L+ /run/opengl-driver - - - - ${package}"
-      (
-        if pkgs.stdenv.isi686 then
-          "L+ /run/opengl-driver-32 - - - - opengl-driver"
-        else if cfg.driSupport32Bit then
-          "L+ /run/opengl-driver-32 - - - - ${package32}"
-        else
-          "r /run/opengl-driver-32"
-      )
-    ];
-
-    environment.sessionVariables.LD_LIBRARY_PATH = mkIf cfg.setLdLibraryPath
-      ([ "/run/opengl-driver/lib" ] ++ optional cfg.driSupport32Bit "/run/opengl-driver-32/lib");
-
-    hardware.opengl.package = mkDefault pkgs.mesa.drivers;
-    hardware.opengl.package32 = mkDefault pkgs.pkgsi686Linux.mesa.drivers;
-
-    boot.extraModulePackages = optional (elem "virtualbox" videoDrivers) kernelPackages.virtualboxGuestAdditions;
-  };
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c400fadef3a2..73cd9827c70b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -51,6 +51,7 @@
   ./hardware/corectrl.nix
   ./hardware/digitalbitbox.nix
   ./hardware/device-tree.nix
+  ./hardware/drivers.nix
   ./hardware/gkraken.nix
   ./hardware/flirc.nix
   ./hardware/gpgsmartcards.nix
@@ -70,7 +71,6 @@
   ./hardware/network/intel-2200bg.nix
   ./hardware/new-lg4ff.nix
   ./hardware/nitrokey.nix
-  ./hardware/opengl.nix
   ./hardware/openrazer.nix
   ./hardware/pcmcia.nix
   ./hardware/printers.nix
diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index adbbf5d9ed4b..8fa3f26769b0 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -8,8 +8,8 @@ let
   steam = pkgs.steam.override {
     extraLibraries = pkgs: with config.hardware.opengl;
       if pkgs.hostPlatform.is64bit
-      then [ package ] ++ extraPackages
-      else [ package32 ] ++ extraPackages32;
+      then packages
+      else packages32;
   };
 in {
   options.programs.steam = {
