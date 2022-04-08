From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sioyek: init at 1.1.0
Date: Fri, 08 Apr 2022 19:06:20 +0000
Message-ID: <167023.c1093255205@nixpkgs.nixlore.dev>
In-Reply-To: <167023@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023#issuecomment-1093255205
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it's possible to omit some of the boilerplate related to qmake by adding qmake to nativeBuildInputs:
```diff
diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
index afedf917103..296fdca5172 100644
--- a/pkgs/applications/misc/sioyek/default.nix
+++ b/pkgs/applications/misc/sioyek/default.nix
@@ -9,6 +9,7 @@
 , openjpeg
 , qt3d
 , qtbase
+, qmake
 , wrapQtAppsHook
 }:
 
@@ -25,29 +26,18 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ gumbo harfbuzz jbig2dec mupdf openjpeg qt3d qtbase ];
 
-  nativeBuildInputs = [ installShellFiles wrapQtAppsHook ];
+  nativeBuildInputs = [ installShellFiles wrapQtAppsHook qmake ];
 
-  buildPhase = ''
-    runHook prebuild
+  postPatch = ''
     # Remove nonexistent lib and insert missing ones
     sed -i 's/-lmupdf-threads/-lfreetype -lgumbo -ljbig2dec -lopenjp2 -ljpeg/' pdf_viewer_build_config.pro
-    qmake pdf_viewer_build_config.pro
-    make
-    runHook postBuild
   '';
+  qmakeFlags = "pdf_viewer_build_config.pro";
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 sioyek $out/bin/sioyek
+  postInstall = ''
     install -Dm644 tutorial.pdf $out/bin/tutorial.pdf
     install -Dm644 -t $out/bin/ pdf_viewer/{keys,prefs}.config
     cp -r pdf_viewer/shaders $out/bin/
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    install -Dm644 resources/sioyek-icon-linux.png $out/share/icons/sioyek-icon-linux.png
-    install -Dm644 resources/sioyek.desktop $out/share/applications/sioyek.desktop
     installManPage resources/sioyek.1
   '';
 

```


Regarding the installation dir: an alternative would be to install everything to $out/opt instead of $out/bin and then have $out/bin/sioyek be a symlink to $out/opt/sioyek. This way $out/bin/ is "clean".

Also please open an issue upstream so that the tutorial and other stuff are installed in $PREFIX/share by `make install`. (It already does so correctly for the desktop file, so that should be possible)
