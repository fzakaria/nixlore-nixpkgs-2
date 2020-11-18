From: "remunds" <raban.emunds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] color switch still not working
Date: Wed, 18 Nov 2020 12:56:50 +0000
Message-ID: <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
In-Reply-To: <104160@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160/commits/b4f8e0120472735bd0d056f1e1c9c2a14408bdff
X-GitHub-Login: remunds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/extensions/pop-os-shell/default.nix        | 10 ++++------
 .../gnome-3/extensions/pop-os-shell/fix-gjs.patch      |  4 ++--
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
index 7b18b837dd3e..0e445cc0495f 100644
--- a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
@@ -11,13 +11,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-KOp/0R7P/iH52njr7JPDKd4fAoN88d/pfou2gWy5QPk=";
   };
 
-  nativeBuildInputs = [ glib nodePackages.typescript ];
+  nativeBuildInputs = [ glib nodePackages.typescript gjs ];
+
+  buildInputs = [ gjs ];
 
   patches = [
-    (substituteAll {
-      src = ./fix-gjs.patch;
-      inherit gjs;
-    })
+    ./fix-gjs.patch
   ];
 
   makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions PLUGIN_BASE=$(out)/share/pop-shell/launcher" ];
@@ -25,7 +24,6 @@ stdenv.mkDerivation rec {
   postInstall = ''
     chmod +x $out/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/main.js
     chmod +x $out/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js
-    echo "heeeelo"
   '';
 
    meta = with stdenv.lib; {
diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch b/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
index 92ddbb4ed5bd..e2f265fd7e7a 100644
--- a/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
+++ b/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
@@ -46,7 +46,7 @@ index 719c29b..8c8748b 100644
 \ No newline at end of file
 +main()
 diff --git a/src/panel_settings.ts b/src/panel_settings.ts
-index 9ee9c68..8edea9f 100644
+index 9ee9c68..e287503 100644
 --- a/src/panel_settings.ts
 +++ b/src/panel_settings.ts
 @@ -323,7 +323,7 @@ function color_selector(ext: Ext, menu: any) {
@@ -54,7 +54,7 @@ index 9ee9c68..8edea9f 100644
      color_button.connect('button-press-event', () => {
          let path = Me.dir.get_path() + "/color_dialog/main.js";
 -        let resp = GLib.spawn_command_line_async(`gjs ${path}`);
-+        let resp = GLib.spawn_command_line_async(`exec .${path}`);
++        let resp = GLib.spawn_command_line_async(path);
          if (!resp) {
  
              return null;
