From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vimPlugins.completion-tabnine: link to TabNine binary
Date: Thu, 01 Oct 2020 12:44:34 +0000
Message-ID: <99264.patch.146836efcc8d@nixpkgs.nixlore.dev>
In-Reply-To: <99264@nixpkgs.nixlore.dev>
References: <99264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99264/commits/146836efcc8d2c09756dd3d91135f04f2325b784
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 3874a85c191a..97f506b7f7e7 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -9,6 +9,7 @@
 , gobject-introspection, glib, wrapGAppsHook
 , substituteAll
 , languagetool
+, tabnine
 , Cocoa, CoreFoundation, CoreServices
 , buildVimPluginFrom2Nix
 , nodePackages
@@ -603,6 +604,15 @@ self: super: {
       ln -s ${maple-bin}/bin/maple $target/bin/maple
     '';
   });
+
+  completion-tabnine = super.completion-tabnine.overrideAttrs(old: {
+    buildInputs = [ tabnine ];
+
+    postFixup = ''
+      mkdir $target/binaries
+      ln -s ${tabnine}/bin/TabNine $target/binaries/TabNine_$(uname -s)
+    '';
+  });
 } // (
   let
     nodePackageNames = [
