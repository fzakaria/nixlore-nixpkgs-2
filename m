From: "Lin Yinfeng" <lin.yinfeng@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/input-method: support user provided RIME data packages
Date: Fri, 03 Mar 2023 08:05:49 +0000
Message-ID: <219315.patch.ae377746372b@nixpkgs.nixlore.dev>
In-Reply-To: <219315@nixpkgs.nixlore.dev>
References: <219315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219315/commits/ae377746372bb4a2ac685e1eaa65fb19b0868f04
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a generic option i18n.inputMethod.rime.packages to specify
rime data packages used by fcitx5-rime and ibus-rime.

1. Add a new option i18n.inputMethod.rime.packages. It will be used by
the fctix5 module and the ibus module to install rime data.

2. Add a new option i18n.inputMethod.rime.enableDefaultRimeData for
compatibility and out-of-box experience. This option replaces
i18n.inputMethod.fcitx5.enableRimeData.

3. Update the fcitx5 module to use the new option. Provide environment
variable in the wrapper instead of adding it to environment.variables.

4. Patch ibus-rime to support the NIX_RIME_DATA_DIR environment
variable. Update the ibus module and wrapper as fctix5.
---
 .../manual/release-notes/rl-2305.section.md   |  4 ++
 nixos/modules/i18n/input-method/fcitx5.nix    | 34 ++++++---------
 nixos/modules/i18n/input-method/ibus.nix      | 11 ++++-
 nixos/modules/i18n/input-method/rime.nix      | 43 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 .../tools/inputmethods/fcitx5/with-addons.nix |  1 +
 .../ibus-engines/ibus-rime/default.nix        |  4 ++
 .../ibus-rime-with-nix-env-variable.patch     | 18 ++++++++
 pkgs/tools/inputmethods/ibus/wrapper.nix      |  1 +
 9 files changed, 94 insertions(+), 23 deletions(-)
 create mode 100644 nixos/modules/i18n/input-method/rime.nix
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-rime/ibus-rime-with-nix-env-variable.patch

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 1bd8906cf64f..09f9474eddc3 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -103,6 +103,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The [services.unifi-video.openFirewall](#opt-services.unifi-video.openFirewall) module option default value has been changed from `true` to `false`. You will need to explicitly set this option to `true`, or configure your firewall.
 
+- The option `i18n.inputMethod.fcitx5.enableRimeData` has been renamed to `i18n.inputMethod.rime.enableDefaultRimeData`, the new option is set to `true` by default.
+
 - Kime has been updated from 2.5.6 to 3.0.2 and the `i18n.inputMethod.kime.config` option has been removed. Users should use `daemonModules`, `iconColor`, and `extraConfig` options under `i18n.inputMethod.kime` instead.
 
 - `tut` has been updated from 1.0.34 to 2.0.0, and now uses the TOML format for the configuration file instead of INI. Additional information can be found [here](https://github.com/RasmusLindroth/tut/releases/tag/2.0.0).
@@ -235,6 +237,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Enabling global redirect in `services.nginx.virtualHosts` now allows one to add exceptions with the `locations` option.
 
+- A new option `i18n.inputMethod.rime.packages` has been added to control the RIME data packages used by `ibus-engines.rime` and `fcitx5-rime`. Add new option `i18n.inputMethod.rime.enableDefaultRimeData` has been added to control whether the `rime-data` package should be added to to `i18n.inputMethod.rime.packages`. The option `enableDefaultRimeData` is set to `true` by default.
+
 - A new option `recommendedBrotliSettings` has been added to `services.nginx`. Learn more about compression in Brotli format [here](https://github.com/google/ngx_brotli/blob/master/README.md).
 
 - Updated recommended settings in `services.nginx.recommendedGzipSettings`:
diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
index aa816c90a3de..25af9c3169cc 100644
--- a/nixos/modules/i18n/input-method/fcitx5.nix
+++ b/nixos/modules/i18n/input-method/fcitx5.nix
@@ -5,10 +5,11 @@ with lib;
 let
   im = config.i18n.inputMethod;
   cfg = im.fcitx5;
-  addons = cfg.addons ++ optional cfg.enableRimeData pkgs.rime-data;
+  rimeEnabled = any (p: p.pname == "fcitx5-rime") cfg.addons;
+  addons = cfg.addons ++ (if rimeEnabled then im.rime.packages else []);
   fcitx5Package = pkgs.fcitx5-with-addons.override { inherit addons; };
-  whetherRimeDataDir = any (p: p.pname == "fcitx5-rime") cfg.addons;
-in {
+in
+{
   options = {
     i18n.inputMethod.fcitx5 = {
       addons = mkOption {
@@ -19,30 +20,21 @@ in {
           Enabled Fcitx5 addons.
         '';
       };
-
-      enableRimeData = mkEnableOption (lib.mdDoc "default rime-data with fcitx5-rime");
     };
   };
 
   config = mkIf (im.enabled == "fcitx5") {
     i18n.inputMethod.package = fcitx5Package;
 
-    environment = mkMerge [{
-      variables = {
-        GTK_IM_MODULE = "fcitx";
-        QT_IM_MODULE = "fcitx";
-        XMODIFIERS = "@im=fcitx";
-        QT_PLUGIN_PATH = [ "${fcitx5Package}/${pkgs.qt6.qtbase.qtPluginPrefix}" ];
-      };
-    }
-    (mkIf whetherRimeDataDir {
-      pathsToLink = [
-        "/share/rime-data"
-      ];
+    environment.variables = {
+      GTK_IM_MODULE = "fcitx";
+      QT_IM_MODULE = "fcitx";
+      XMODIFIERS = "@im=fcitx";
+      QT_PLUGIN_PATH = [ "${fcitx5Package}/${pkgs.qt6.qtbase.qtPluginPrefix}" ];
+    };
 
-      variables =  {
-        NIX_RIME_DATA_DIR = "/run/current-system/sw/share/rime-data";
-      };
-    })];
+    i18n.inputMethod.rime.packages = lib.mkIf rimeEnabled [
+      pkgs.fcitx5-rime # fcitx5-rime contains rime data fcitx5.yaml
+    ];
   };
 }
diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index 520db128acd9..ed5b1ee6ca96 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -3,8 +3,11 @@
 with lib;
 
 let
-  cfg = config.i18n.inputMethod.ibus;
-  ibusPackage = pkgs.ibus-with-plugins.override { plugins = cfg.engines; };
+  im = config.i18n.inputMethod;
+  cfg = im.ibus;
+  rimeEnabled = any (p: p.pname == "ibus-rime") cfg.engines;
+  plugins = cfg.engines ++ (if rimeEnabled then im.rime.packages else []);
+  ibusPackage = pkgs.ibus-with-plugins.override { inherit plugins; };
   ibusEngine = types.package // {
     name  = "ibus-engine";
     check = x: (lib.types.package.check x) && (attrByPath ["meta" "isIbusEngine"] false x);
@@ -81,6 +84,10 @@ in
     xdg.portal.extraPortals = mkIf config.xdg.portal.enable [
       ibusPackage
     ];
+
+    i18n.inputMethod.rime.packages = lib.mkIf rimeEnabled [
+      pkgs.ibus-engines.rime # ibus-rime contains rime data ibus_rime.yaml
+    ];
   };
 
   # uses attributes of the linked package
diff --git a/nixos/modules/i18n/input-method/rime.nix b/nixos/modules/i18n/input-method/rime.nix
new file mode 100644
index 000000000000..2aa11b709c6e
--- /dev/null
+++ b/nixos/modules/i18n/input-method/rime.nix
@@ -0,0 +1,43 @@
+{ config, pkgs, lib, ... }:
+
+let
+  cfg = config.i18n.inputMethod.rime;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "i18n" "inputMethod" "fcitx5" "enableRimeData" ]
+                               [ "i18n" "inputMethod" "rime" "enableDefaultRimeData" ])
+  ];
+
+  options = {
+    i18n.inputMethod.rime = {
+      # cfg.packages is used by different rime input method in different way,
+      # currently including ibus-rime and fcitx5-rime
+      packages = lib.mkOption {
+        type = with lib.types; listOf package;
+        default = [ ];
+        description = lib.mdDoc ''
+          List of RIME packages to install.
+        '';
+      };
+
+      enableDefaultRimeData = lib.mkOption {
+        type = with lib.types; bool;
+        # default is true so that default RIME schames works out-of-box
+        # expirenced users can disable it
+        default = true;
+        description = lib.mdDoc ''
+          Whether to enable the default rime-data package.
+          Default RIME schemas including luna pinyin are included in the package.
+        '';
+      };
+    };
+  };
+
+  config = {
+    # cfg.enableDefaultRimeData simply add the default rime-data package to cfg.packages
+    i18n.inputMethod.rime.packages = lib.mkIf cfg.enableDefaultRimeData [
+      pkgs.rime-data
+    ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e1e30c99a447..c4198e75da45 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -111,6 +111,7 @@
   ./i18n/input-method/kime.nix
   ./i18n/input-method/nabi.nix
   ./i18n/input-method/uim.nix
+  ./i18n/input-method/rime.nix
   ./installer/tools/tools.nix
   ./misc/assertions.nix
   ./misc/crashdump.nix
diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
index d2d1e2f992ae..ddeb9fc75891 100644
--- a/pkgs/tools/inputmethods/fcitx5/with-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
@@ -11,6 +11,7 @@ symlinkJoin {
     wrapProgram $out/bin/fcitx5 \
       --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
       --suffix XDG_DATA_DIRS : "$out/share" \
+      --suffix NIX_RIME_DATA_DIR : "$out/share/rime-data" \
       --suffix PATH : "$out/bin" \
       --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath (lib.flatten (map (x: x.extraLdLibraries or []) addons))}
 
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
index d415b6b5a45d..ce34458ef3fe 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
     sha256 = "0gdxg6ia0i31jn3cvh1nrsjga1j31hf8a2zfgg8rzn25chrfr319";
   };
 
+  patches = [
+    ./ibus-rime-with-nix-env-variable.patch
+  ];
+
   buildInputs = [ gdk-pixbuf glib ibus libnotify librime rime-data ];
   nativeBuildInputs = [ cmake pkg-config ];
 
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/ibus-rime-with-nix-env-variable.patch b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/ibus-rime-with-nix-env-variable.patch
new file mode 100644
index 000000000000..0a6a32d89689
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/ibus-rime-with-nix-env-variable.patch
@@ -0,0 +1,18 @@
+diff --git a/rime_main.c b/rime_main.c
+index c0e9229..c7cca93 100644
+--- a/rime_main.c
++++ b/rime_main.c
+@@ -56,7 +56,12 @@ static void notification_handler(void* context_object,
+ }
+ 
+ static void fill_traits(RimeTraits *traits) {
+-  traits->shared_data_dir = IBUS_RIME_SHARED_DATA_DIR;
++  const char* nix_rime_data_dir = getenv("NIX_RIME_DATA_DIR");
++  if (nix_rime_data_dir != NULL) {
++    traits->shared_data_dir = nix_rime_data_dir;
++  } else {
++    traits->shared_data_dir = IBUS_RIME_SHARED_DATA_DIR;
++  }
+   traits->distribution_name = DISTRIBUTION_NAME;
+   traits->distribution_code_name = DISTRIBUTION_CODE_NAME;
+   traits->distribution_version = DISTRIBUTION_VERSION;
diff --git a/pkgs/tools/inputmethods/ibus/wrapper.nix b/pkgs/tools/inputmethods/ibus/wrapper.nix
index c1328fbe984a..38a85532e248 100644
--- a/pkgs/tools/inputmethods/ibus/wrapper.nix
+++ b/pkgs/tools/inputmethods/ibus/wrapper.nix
@@ -66,6 +66,7 @@ buildEnv {
           --set IBUS_TABLE_DATA_DIR "$out/share" \
           --set IBUS_TABLE_LIB_LOCATION "$out/libexec" \
           --set IBUS_TABLE_LOCATION "$out/share/ibus-table" \
+          --set NIX_RIME_DATA_DIR "$out/share/rime-data" \
           --prefix PYTHONPATH : "$PYTHONPATH" \
           --prefix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
           --suffix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" \
