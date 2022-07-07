From: "Wei Tang" <wei@that.world>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/flatpak: pass system fonts
Date: Thu, 07 Jul 2022 06:37:42 +0000
Message-ID: <180433.patch.17dd7933a89f@nixpkgs.nixlore.dev>
In-Reply-To: <180433@nixpkgs.nixlore.dev>
References: <180433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180433/commits/17dd7933a89f3aa081532358ab551cbc82d47d0f
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/flatpak.nix | 29 ++++++++++++++++++---
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index 5fecc64b4f70..53851ec0015f 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -5,10 +5,31 @@ with lib;
 
 let
   cfg = config.services.flatpak;
+
+  fontDirCfg = config.fonts.fontDir;
+  x11Fonts = pkgs.runCommand "X11-flatpak-fonts" { preferLocalBuild = true; } ''
+    mkdir -p "$out"
+    font_regexp='.*\.\(ttf\|ttc\|otf\|pcf\|pfa\|pfb\|bdf\)\(\.gz\)?'
+    find ${toString config.fonts.fonts} -regex "$font_regexp" \
+      -exec cp '{}' "$out" \;
+    cd "$out"
+    ${optionalString fontDirCfg.decompressFonts ''
+      ${pkgs.gzip}/bin/gunzip -f *.gz
+    ''}
+    ${pkgs.xorg.mkfontscale}/bin/mkfontscale
+    ${pkgs.xorg.mkfontdir}/bin/mkfontdir
+    cat $(find ${pkgs.xorg.fontalias}/ -name fonts.alias) >fonts.alias
+  '';
+  pkg = if fontDirCfg.enable then pkgs.flatpak.overrideAttrs (finalAttrs: previousAttrs: {
+    configureFlags = previousAttrs.configureFlags ++ [
+      "--with-system-fonts-dir=${x11Fonts}"
+    ];
+  }) else pkgs.flatpak;
+
 in {
   meta = {
     doc = ./flatpak.xml;
-    maintainers = pkgs.flatpak.meta.maintainers;
+    maintainers = pkg.meta.maintainers;
   };
 
   ###### interface
@@ -28,13 +49,13 @@ in {
       }
     ];
 
-    environment.systemPackages = [ pkgs.flatpak ];
+    environment.systemPackages = [ pkg ];
 
     security.polkit.enable = true;
 
-    services.dbus.packages = [ pkgs.flatpak ];
+    services.dbus.packages = [ pkg ];
 
-    systemd.packages = [ pkgs.flatpak ];
+    systemd.packages = [ pkg ];
 
     environment.profiles = [
       "$HOME/.local/share/flatpak/exports"
