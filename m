From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 1.1.0 -> 1.2.0
Date: Sun, 29 Aug 2021 20:07:23 +0000
Message-ID: <132814.c907863298@nixpkgs.nixlore.dev>
In-Reply-To: <132814@nixpkgs.nixlore.dev>
References: <132814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132814#issuecomment-907863298
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking, I can't run this package on my non-NixOS PinePhone since upstream switched to GTK4. Still have to find the time & space to get Mobile NixOS set up… :sweat_smile:

@Mindavi Is something like this enough to get it working on your end?

```diff
diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
index 9b1377e520c..ce2d0ce64bb 100644
--- a/pkgs/applications/graphics/megapixels/default.nix
+++ b/pkgs/applications/graphics/megapixels/default.nix
@@ -5,6 +5,7 @@
 , ninja
 , pkg-config
 , wrapGAppsHook
+, glib
 , epoxy
 , gtk4
 , zbar
@@ -35,7 +36,13 @@ stdenv.mkDerivation rec {
     sha256 = "0jnfzwvq58p4ksyifma10i158r2fb7fv72ymibgcxbnx596xpjb2";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config wrapGAppsHook ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook
+    glib
+  ];
 
   buildInputs = [
     epoxy
@@ -43,6 +50,10 @@ stdenv.mkDerivation rec {
     zbar
   ];
 
+  postInstall = ''
+    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
   preFixup = optionalString (tiffSupport || jpgSupport) ''
     gappsWrapperArgs+=(
       --prefix PATH : ${runtimePath}
```
