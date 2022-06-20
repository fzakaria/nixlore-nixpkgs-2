From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/41] koreader-bin: init at 2022.05.01
Date: Mon, 20 Jun 2022 12:25:34 +0000
Message-ID: <178320.patch.ffd5833f65f6@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/ffd5833f65f6854df4281e328dd162014374b24f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/bin.nix | 64 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  1 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/applications/misc/koreader/bin.nix

diff --git a/pkgs/applications/misc/koreader/bin.nix b/pkgs/applications/misc/koreader/bin.nix
new file mode 100644
index 000000000000..b2dcb0715057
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
+let
+  fonts = import ./fonts.nix { inherit lib fetchurl nerdfonts; };
+in stdenv.mkDerivation rec {
+  pname = "koreader-bin";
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
+  installPhase = with fonts; ''
+    mkdir -p $out
+    cp -R usr/* $out/
+    ln -sf ${luajit}/bin/luajit $out/lib/koreader/luajit
+    ln -sf ${sdcv}/bin/sdcv $out/lib/koreader/sdcv
+    ln -sf ${gnutar}/bin/tar $out/lib/koreader/tar
+    find $out -xtype l -delete
+    ''
+  + fonts.installPhase +
+    ''
+    wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [ gtk3-x11 SDL2 glib ]
+    }
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/koreader/koreader";
+    description =
+      "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
+    platforms = intersectLists platforms.x86_64 platforms.linux;
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ contrun neonfuz];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0a8e10d1fd1..785217037b94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24591,6 +24591,7 @@ with pkgs;
   };
 
   koreader = callPackage ../applications/misc/koreader {};
+  koreader-bin = callPackage ../applications/misc/koreader/bin.nix {};
 
   kreative-square-fonts = callPackage ../data/fonts/kreative-square-fonts { };
 
