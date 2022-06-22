From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] koreader-bin: rename from koreader per @AndersonTorres suggestion
Date: Wed, 22 Jun 2022 11:13:24 +0000
Message-ID: <178557.patch.3b2d99f905ec@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557/commits/3b2d99f905ec19de28faa994242f67b3b4c1c1fd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/178320#issuecomment-1161032058
---
 pkgs/applications/misc/koreader/bin.nix     | 64 +++++++++++++++++++++
 pkgs/applications/misc/koreader/default.nix | 64 ---------------------
 pkgs/top-level/all-packages.nix             |  2 +-
 3 files changed, 65 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/applications/misc/koreader/bin.nix
 delete mode 100644 pkgs/applications/misc/koreader/default.nix

diff --git a/pkgs/applications/misc/koreader/bin.nix b/pkgs/applications/misc/koreader/bin.nix
new file mode 100644
index 000000000000..b428690b7a40
--- /dev/null
+++ b/pkgs/applications/misc/koreader/bin.nix
@@ -0,0 +1,64 @@
+{ lib, stdenv
+, fetchurl
+, makeWrapper
+, dpkg
+, glib
+, gnutar
+, gtk3-x11
+, luajit
+, sdcv
+, SDL2
+, noto-fonts
+, nerdfonts }:
+let font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
+in stdenv.mkDerivation rec {
+  pname = "koreader";
+  version = "2022.05.1";
+
+  src = fetchurl {
+    url =
+      "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
+    sha256 = "sha256-Uz8fzF/SdKNRywoIb8B/iHRuXDwRyw7wH7bL9vRzPfY=";
+  };
+
+  sourceRoot = ".";
+  nativeBuildInputs = [ makeWrapper dpkg ];
+  buildInputs = [
+    glib
+    gnutar
+    gtk3-x11
+    luajit
+    sdcv
+    SDL2
+  ];
+  unpackCmd = "dpkg-deb -x ${src} .";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R usr/* $out/
+    ln -sf ${luajit}/bin/luajit $out/lib/koreader/luajit
+    ln -sf ${sdcv}/bin/sdcv $out/lib/koreader/sdcv
+    ln -sf ${gnutar}/bin/tar $out/lib/koreader/tar
+    find $out -xtype l -delete
+    for i in ${noto-fonts}/share/fonts/truetype/noto/*; do
+        ln -s "$i" $out/lib/koreader/fonts/noto/
+    done
+    ln -s "${font-droid}/share/fonts/opentype/NerdFonts/Droid Sans Mono Nerd Font Complete Mono.otf" $out/lib/koreader/fonts/droid/DroidSansMono.ttf
+    wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [ gtk3-x11 SDL2 glib ]
+    }
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/koreader/koreader";
+    description =
+      "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = intersectLists platforms.x86_64 platforms.linux;
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ contrun neonfuz];
+  };
+}
diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
deleted file mode 100644
index b428690b7a40..000000000000
--- a/pkgs/applications/misc/koreader/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib, stdenv
-, fetchurl
-, makeWrapper
-, dpkg
-, glib
-, gnutar
-, gtk3-x11
-, luajit
-, sdcv
-, SDL2
-, noto-fonts
-, nerdfonts }:
-let font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
-in stdenv.mkDerivation rec {
-  pname = "koreader";
-  version = "2022.05.1";
-
-  src = fetchurl {
-    url =
-      "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
-    sha256 = "sha256-Uz8fzF/SdKNRywoIb8B/iHRuXDwRyw7wH7bL9vRzPfY=";
-  };
-
-  sourceRoot = ".";
-  nativeBuildInputs = [ makeWrapper dpkg ];
-  buildInputs = [
-    glib
-    gnutar
-    gtk3-x11
-    luajit
-    sdcv
-    SDL2
-  ];
-  unpackCmd = "dpkg-deb -x ${src} .";
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out
-    cp -R usr/* $out/
-    ln -sf ${luajit}/bin/luajit $out/lib/koreader/luajit
-    ln -sf ${sdcv}/bin/sdcv $out/lib/koreader/sdcv
-    ln -sf ${gnutar}/bin/tar $out/lib/koreader/tar
-    find $out -xtype l -delete
-    for i in ${noto-fonts}/share/fonts/truetype/noto/*; do
-        ln -s "$i" $out/lib/koreader/fonts/noto/
-    done
-    ln -s "${font-droid}/share/fonts/opentype/NerdFonts/Droid Sans Mono Nerd Font Complete Mono.otf" $out/lib/koreader/fonts/droid/DroidSansMono.ttf
-    wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [ gtk3-x11 SDL2 glib ]
-    }
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/koreader/koreader";
-    description =
-      "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = intersectLists platforms.x86_64 platforms.linux;
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ contrun neonfuz];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9050a4cb7c0c..406af6ebf9bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24622,7 +24622,7 @@ with pkgs;
     inherit (libsForQt5.kdeFrameworks) breeze-icons;
   };
 
-  koreader = callPackage ../applications/misc/koreader {};
+  koreader-bin = callPackage ../applications/misc/koreader/bin.nix {};
 
   kreative-square-fonts = callPackage ../data/fonts/kreative-square-fonts { };
 
