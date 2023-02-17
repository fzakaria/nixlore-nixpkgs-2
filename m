From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] budgie.budgie-gsettings-overrides: init
Date: Fri, 17 Feb 2023 03:06:27 +0000
Message-ID: <216737.patch.297cfa71e64a@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737/commits/297cfa71e64a53016f17d4aedf8b312843200b7c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 .../budgie-gsettings-overrides/default.nix    | 78 +++++++++++++++++++
 pkgs/desktops/budgie/default.nix              |  1 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix

diff --git a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
new file mode 100644
index 000000000000..c9e2632b62f9
--- /dev/null
+++ b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, runCommand
+, budgie-desktop
+, budgie-desktop-view
+, glib
+, gnome
+, gsettings-desktop-schemas
+, mate
+, nixos-artwork
+, nixos-background-light ? nixos-artwork.wallpapers.nineish
+, nixos-background-dark ? nixos-artwork.wallpapers.nineish-dark-gray
+, extraGSettingsOverrides ? ""
+, extraGSettingsOverridePackages ? []
+}:
+
+let
+  inherit (lib) concatMapStringsSep;
+
+  gsettingsOverrides = ''
+    [org.gnome.desktop.background:Budgie]
+    picture-uri="file://${nixos-background-light.gnomeFilePath}"
+    picture-uri-dark="file://${nixos-background-dark.gnomeFilePath}"
+
+    [org.gnome.desktop.screensaver:Budgie]
+    picture-uri="file://${nixos-background-dark.gnomeFilePath}"
+
+    [org.gnome.desktop.interface:Budgie]
+    gtk-theme="Qogir"
+    icon-theme="Qogir"
+    cursor-theme="Qogir"
+    font-name="Noto Sans 10"
+    document-font-name="Noto Sans 10"
+    monospace-font-name="Hack 10"
+    enable-hot-corners=true
+
+    [org.gnome.desktop.wm.preferences:Budgie]
+    titlebar-font="Noto Sans Bold 10"
+
+    [org.gnome.mutter:Budgie]
+    workspaces-only-on-primary=true
+
+    [com.solus-project.budgie-panel:Budgie]
+    dark-theme=false
+    builtin-theme=false
+
+    [com.solus-project.icon-tasklist:Budgie]
+    pinned-launchers=["nemo.desktop", "vlc.desktop", "mate-terminal.desktop"]
+
+    [org.buddiesofbudgie.budgie-desktop-view:Budgie]
+    show=true
+    click-policy="double"
+    terminal="${mate.mate-terminal}/bin/mate-terminal"
+
+    ${extraGSettingsOverrides}
+  '';
+
+  gsettingsOverridePackages = [
+      budgie-desktop
+      budgie-desktop-view
+      gsettings-desktop-schemas
+      gnome.mutter
+  ] ++ extraGSettingsOverridePackages;
+
+in
+  runCommand "budgie-gsettings-overrides" { preferLocalBuild = true; } ''
+    data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
+    schema_dir="$data_dir/glib-2.0/schemas"
+    mkdir -p "$schema_dir"
+
+    ${concatMapStringsSep "\n" (pkg: "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\"") gsettingsOverridePackages}
+
+    chmod -R a+w "$data_dir"
+    cat - > "$schema_dir/zz-nixos-defaults.gschema.override" <<- EOF
+    ${gsettingsOverrides}
+    EOF
+
+    ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
+  ''
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 9d6ede5595b5..24a461a16703 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -5,5 +5,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   budgie-control-center = callPackage ./budgie-control-center { };
   budgie-desktop = callPackage ./budgie-desktop { };
   budgie-desktop-view = callPackage ./budgie-desktop-view { };
+  budgie-gsettings-overrides = callPackage ./budgie-gsettings-overrides { };
   budgie-screensaver = callPackage ./budgie-screensaver { };
 })
