From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] deepin.dde-gsettings-schemas: init
Date: Mon, 24 Apr 2023 09:42:08 +0000
Message-ID: <227936.patch.7eafa1814258@nixpkgs.nixlore.dev>
In-Reply-To: <227936@nixpkgs.nixlore.dev>
References: <227936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227936/commits/7eafa181425883605aa78b6c36be916113d35700
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../core/dde-gsettings-schemas/default.nix    | 57 +++++++++++++++++++
 pkgs/desktops/deepin/default.nix              |  1 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix

diff --git a/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix b/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix
new file mode 100644
index 000000000000..868f518e540f
--- /dev/null
+++ b/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, runCommand
+, glib
+, gtk3
+, dtkcommon
+, dde-dock
+, startdde
+, dde-launcher
+, dde-session-shell
+, dde-session-ui
+, dde-control-center
+, dde-file-manager
+, deepin-desktop-schemas
+, deepin-movie-reborn
+, deepin-screen-recorder
+, deepin-system-monitor
+, extraGSettingsOverrides ? ""
+, extraGSettingsOverridePackages ? [ ]
+}:
+
+let
+  gsettingsOverridePackages = [
+    dtkcommon
+    dde-dock
+    startdde
+    dde-launcher
+    dde-session-shell
+    dde-session-ui
+    dde-control-center
+    dde-file-manager
+    deepin-desktop-schemas
+    deepin-movie-reborn
+    deepin-screen-recorder
+    deepin-system-monitor
+  ] ++ extraGSettingsOverridePackages;
+
+in
+with lib;
+
+# TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
+runCommand "nixos-gsettings-desktop-schemas" { }
+  ''
+    schema_dir=$out/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas
+
+    mkdir -p $schema_dir
+
+    ${concatMapStrings (pkg: "cp -rvf ${glib.getSchemaPath pkg}/* $schema_dir\n") gsettingsOverridePackages}
+
+    chmod -R a+w $out/share/gsettings-schemas/nixos-gsettings-overrides
+
+    cat - > $schema_dir/nixos-defaults.gschema.override <<- EOF
+    ${extraGSettingsOverrides}
+    EOF
+
+    ${glib.dev}/bin/glib-compile-schemas $schema_dir
+  ''
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 7f89e20a7a34..c11114e9899f 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -37,6 +37,7 @@ let
     dde-session-ui = callPackage ./core/dde-session-ui { };
     dde-polkit-agent = callPackage ./core/dde-polkit-agent { };
     dpa-ext-gnomekeyring = callPackage ./core/dpa-ext-gnomekeyring { };
+    dde-gsettings-schemas = callPackage ./core/dde-gsettings-schemas { };
 
     #### Dtk Application
     deepin-album = callPackage ./apps/deepin-album { };
