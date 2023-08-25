From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5: add `$GDK_PIXBUF_MODULE_FILE` to wrapper
Date: Fri, 25 Aug 2023 21:18:39 +0000
Message-ID: <251452.patch.b4c3eb3f5f69@nixpkgs.nixlore.dev>
In-Reply-To: <251452@nixpkgs.nixlore.dev>
References: <251452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251452/commits/b4c3eb3f5f69d27d91d938ad2e124f50b598880d
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This environment variable is not inherited when `fcitx5` is run as a service, which prevents `fcitx5` from loading `.svg` icon files.
---
 pkgs/tools/inputmethods/fcitx5/with-addons.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
index e2870dc1f561b..677adcd281ffc 100644
--- a/pkgs/tools/inputmethods/fcitx5/with-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
@@ -6,6 +6,8 @@
 , fcitx5-configtool
 , fcitx5-qt
 , fcitx5-gtk
+, gdk-pixbuf
+, librsvg
 , addons ? [ ]
 }:
 
@@ -20,12 +22,18 @@ symlinkJoin {
     fcitx5-configtool
   ] ++ addons;
 
+  buildInputs = [
+    gdk-pixbuf
+    librsvg
+  ];
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   postBuild = ''
     wrapProgram $out/bin/fcitx5 \
       --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
       --suffix XDG_DATA_DIRS : "$out/share" \
+      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
       --suffix PATH : "$out/bin" \
       --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath (lib.flatten (map (x: x.extraLdLibraries or []) addons))}"
 
