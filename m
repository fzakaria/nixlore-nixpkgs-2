From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome/xkb-settings: init
Date: Thu, 28 Sep 2023 13:26:51 +0000
Message-ID: <257837.patch.3e32c392d477@nixpkgs.nixlore.dev>
In-Reply-To: <257837@nixpkgs.nixlore.dev>
References: <257837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257837/commits/3e32c392d477e197d890b562f1e3f340a0e42c6f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.xserver.xkbLayout` does not really work in GNOME,
which is a common source of confusion for newcomers.
Let’s add an option inspired by `console.useXkbConfig`
reflecting the X server options in GNOME settings.
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/desktops/gnome/xkb-settings.nix  | 92 +++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 nixos/modules/services/desktops/gnome/xkb-settings.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e17d430e59b6..1bcd23cbf3d5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -459,6 +459,7 @@
   ./services/desktops/gnome/sushi.nix
   ./services/desktops/gnome/tracker-miners.nix
   ./services/desktops/gnome/tracker.nix
+  ./services/desktops/gnome/xkb-settings.nix
   ./services/desktops/gsignond.nix
   ./services/desktops/gvfs.nix
   ./services/desktops/malcontent.nix
diff --git a/nixos/modules/services/desktops/gnome/xkb-settings.nix b/nixos/modules/services/desktops/gnome/xkb-settings.nix
new file mode 100644
index 000000000000..41a2eb1c4f2a
--- /dev/null
+++ b/nixos/modules/services/desktops/gnome/xkb-settings.nix
@@ -0,0 +1,92 @@
+# GNOME Settings Daemon
+
+{ config, lib, ... }:
+
+let
+  xcfg = config.services.xserver;
+
+  splitToParts = str: if str == "" then [] else builtins.filter builtins.isString (builtins.split ",\s*" str);
+
+  layouts = splitToParts xcfg.layout;
+  variantsUnpadded = splitToParts xcfg.xkbVariant;
+  variants =
+    let
+      padding = lib.max 0 (builtins.length layouts - builtins.length variantsUnpadded);
+    in
+    variantsUnpadded ++ lib.replicate padding "";
+in
+
+{
+
+  meta = {
+    maintainers = lib.teams.gnome.members;
+  };
+
+  options = {
+    services.gnome.useXkbConfig = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        If enabled, configure the keyboard layout in GNOME Settings Daemon to match [xserver keyboard settings](#opt-services.xserver.layout).
+      '';
+    };
+  };
+
+  config = lib.mkIf config.services.gnome.useXkbConfig {
+    assertions = [
+      {
+        /*
+        X appears to ignore the variant option when it is not the same type (string/list) as layout, compare:
+
+            xkbvalidate pc104 us,cz,pl qwerty ""
+            xkbvalidate pc104 us qwerty, ""
+
+        and
+
+            xkbvalidate pc104 us,cz,pl qwerty, ""
+        */
+        assertion = variantsUnpadded != [] -> (builtins.length layouts == 1) == (builtins.length variantsUnpadded == 1);
+        message = "services.xserver.layout and services.xserver.xkbVariant should have the same number of comma-separated items.";
+      }
+    ];
+
+    programs = {
+      dconf = {
+        profiles = {
+          user = {
+            databases = [
+              {
+                # Disallow changing the input settings in Control Center since unlike with NixOS options,
+                # there is no merging between databases and user-db would just replace this.
+                lockAll = true;
+
+                settings = {
+                  "org/gnome/desktop/input-sources" = {
+                    sources =
+                      if variants != [] then
+                        lib.zipListsWith
+                          (layout: variant: lib.gvariant.mkTuple [
+                            "xkb"
+                            "${layout}${lib.optionalString (variant != "") "+" + variant}"
+                          ])
+                          layouts
+                          variants
+                      else
+                        builtins.map
+                          (layout: lib.gvariant.mkTuple [
+                            "xkb"
+                            layout
+                          ])
+                          layouts
+                      ;
+                    xkb-options = splitToParts xcfg.xkbOptions;
+                  };
+                };
+              }
+            ];
+          };
+        };
+      };
+    };
+  };
+}
