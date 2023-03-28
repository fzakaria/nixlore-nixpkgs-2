From: "simeplejack-src" <44681794+simplejack-src@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce4-panel: Allow embedding plugins in derivation.
Date: Tue, 28 Mar 2023 19:02:46 +0000
Message-ID: <223616.patch.2926fb98af78@nixpkgs.nixlore.dev>
In-Reply-To: <223616@nixpkgs.nixlore.dev>
References: <223616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223616/commits/2926fb98af7853569b20d314b7c84795ed72e2be
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows xfce4-panel plugins to be embedded in the xfce4-panel derivation and be subesquently found when the xfce4-panel program is launched. This allows xfce4-panel plugins to be used outside of a NixOS system configuration (i.e. non-NixOS systems, home-manger, etc.). This is a non-breaking change (NixOS users continue to specify their plugins as usual).
---
 .../xfce/core/xfce4-panel/default.nix         | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-panel/default.nix b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
index c5489cc88022..ad14e1afadfa 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
@@ -11,8 +11,17 @@
 , tzdata
 , vala
 , xfconf
+, isNixOS ? true
+, lndir
+, embedPlugins ? []
 }:
 
+assert lib.assertMsg (if isNixOS
+                      then (embedPlugins == [])
+                      else true) ''
+  NixOS does not embed xfce4-panel plugins (use systemPackages instead)
+'';
+
 mkXfceDerivation {
   category = "xfce";
   pname = "xfce4-panel";
@@ -40,13 +49,21 @@ mkXfceDerivation {
     libxfce4util
   ];
 
-  patches = [ ./xfce4-panel-datadir.patch ];
+  patches = lib.optional isNixOS [ ./xfce4-panel-datadir.patch ];
 
   postPatch = ''
     substituteInPlace plugins/clock/clock.c \
        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
   '';
 
+  inherit embedPlugins;
+  passAsFile = [ "embedPlugins" ];
+  postInstall = lib.optionalString (embedPlugins != []) ''
+    for p in $(cat "$embedPluginsPath"); do
+      ${lndir}/bin/lndir "$p" "$out"
+    done 2>&1
+  '';
+
   meta = with lib; {
     description = "Panel for the Xfce desktop environment";
     maintainers = with maintainers; [ ] ++ teams.xfce.members;
