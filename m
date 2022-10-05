From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.6 -> 7.0
Date: Wed, 05 Oct 2022 16:52:25 +0000
Message-ID: <184247.c1268686245@nixpkgs.nixlore.dev>
In-Reply-To: <184247@nixpkgs.nixlore.dev>
References: <184247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184247#issuecomment-1268686245
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

furniture-editor-1.30 and textures-editor-1.8 also build and start for me with
```patch
diff --git a/pkgs/applications/misc/sweethome3d/editors.nix b/pkgs/applications/misc/sweethome3d/editors.nix
index 9ef9fd0f7f4..cbea09ed3c0 100644
--- a/pkgs/applications/misc/sweethome3d/editors.nix
+++ b/pkgs/applications/misc/sweethome3d/editors.nix
@@ -86,27 +86,27 @@ let
 in {
 
   textures-editor = mkEditorProject rec {
-    version = "1.7";
+    version = "1.8";
     module = "TexturesLibraryEditor";
     pname = module;
     description = "Easily create SH3T files and edit the properties of the texture images it contain";
     license = lib.licenses.gpl2Plus;
     src = fetchurl {
       url = "mirror://sourceforge/sweethome3d/${module}-${version}-src.zip";
-      sha256 = "03vb9y645qzffxxdhgbjb0d98k3lafxckg2vh2s86j62b6357d0h";
+      hash = "sha256:1a6cn07gjprx874skcs300yniakiwn258288p7nrx8grsb2vl51d";
     };
     desktopName = "Sweet Home 3D - Textures Library Editor";
   };
 
   furniture-editor = mkEditorProject rec {
-    version = "1.28";
+    version = "1.30";
     module = "FurnitureLibraryEditor";
     pname = module;
     description = "Quickly create SH3F files and edit the properties of the 3D models it contain";
     license = lib.licenses.gpl2;
     src = fetchurl {
       url = "mirror://sourceforge/sweethome3d/${module}-${version}-src.zip";
-      sha256 = "sha256-r5xJlUctUdcknJfm8rbz+bdzFhqgHsHpHwxEC4mItws=";
+      hash = "sha256:0g4ynbfqfi2wcjr5f676qp1vkfywx7kizpc0s79irc2i0asnbz0g";
     };
     desktopName = "Sweet Home 3D - Furniture Library Editor";
   };
```
