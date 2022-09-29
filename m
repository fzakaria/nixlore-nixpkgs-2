From: "card" <cardenaso11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hakuneko: initial x86_64-darwin support
Date: Thu, 29 Sep 2022 23:44:46 +0000
Message-ID: <193606.patch.12a98a02990a@nixpkgs.nixlore.dev>
In-Reply-To: <193606@nixpkgs.nixlore.dev>
References: <193606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193606/commits/12a98a02990a8ca6a602494563d5ea9e07c5bed6
X-GitHub-Login: cardenaso11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hakuneko/darwin.nix  | 28 +++++++++
 pkgs/tools/misc/hakuneko/default.nix | 85 +++++++++-------------------
 pkgs/tools/misc/hakuneko/linux.nix   | 65 +++++++++++++++++++++
 3 files changed, 120 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/tools/misc/hakuneko/darwin.nix
 create mode 100644 pkgs/tools/misc/hakuneko/linux.nix

diff --git a/pkgs/tools/misc/hakuneko/darwin.nix b/pkgs/tools/misc/hakuneko/darwin.nix
new file mode 100644
index 000000000000..e0922d9d23f4
--- /dev/null
+++ b/pkgs/tools/misc/hakuneko/darwin.nix
@@ -0,0 +1,28 @@
+{ fetchurl
+, stdenv
+, lib
+, undmg
+, src
+, pname
+, version
+, meta
+, desktopName
+}:
+stdenv.mkDerivation rec {
+  inherit pname version src meta desktopName;
+
+  nativeBuildInputs = [
+    undmg
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r "${desktopName}.app" "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+}
diff --git a/pkgs/tools/misc/hakuneko/default.nix b/pkgs/tools/misc/hakuneko/default.nix
index 128cddd8c682..3b9e920266ae 100644
--- a/pkgs/tools/misc/hakuneko/default.nix
+++ b/pkgs/tools/misc/hakuneko/default.nix
@@ -8,67 +8,12 @@
 , stdenv
 , lib
 , wrapGAppsHook
+, callPackage
 }:
 let
-  desktopItem = makeDesktopItem {
-    desktopName = "HakuNeko Desktop";
-    genericName = "Manga & Anime Downloader";
-    categories = [ "Network" "FileTransfer" ];
-    exec = "hakuneko";
-    icon = "hakuneko-desktop";
-    name = "hakuneko-desktop";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "hakuneko";
   version = "6.1.7";
-
-  src = {
-    "x86_64-linux" = fetchurl {
-      url = "https://github.com/manga-download/hakuneko/releases/download/v${version}/hakuneko-desktop_${version}_linux_amd64.deb";
-      sha256 = "06bb17d7a06bb0601053eaaf423f9176f06ff3636cc43ffc024438e1962dcd02";
-    };
-    "i686-linux" = fetchurl {
-      url = "https://github.com/manga-download/hakuneko/releases/download/v${version}/hakuneko-desktop_${version}_linux_i386.deb";
-      sha256 = "32017d26bafffaaf0a83dd6954d3926557014af4022a972371169c56c0e3d98b";
-    };
-  }."${stdenv.hostPlatform.system}";
-
-  dontBuild = true;
-  dontConfigure = true;
-  dontPatchELF = true;
-  dontWrapGApps = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-    makeWrapper
-    wrapGAppsHook
-  ];
-
-  buildInputs = atomEnv.packages;
-
-  unpackPhase = ''
-    # The deb file contains a setuid binary, so 'dpkg -x' doesn't work here
-    dpkg --fsys-tarfile $src | tar --extract
-  '';
-
-  installPhase = ''
-    cp -R usr "$out"
-    # Overwrite existing .desktop file.
-    cp "${desktopItem}/share/applications/hakuneko-desktop.desktop" \
-       "$out/share/applications/hakuneko-desktop.desktop"
-  '';
-
-  runtimeDependencies = [
-    (lib.getLib udev)
-  ];
-
-  postFixup = ''
-    makeWrapper $out/lib/hakuneko-desktop/hakuneko $out/bin/hakuneko \
-      "''${gappsWrapperArgs[@]}"
-  '';
-
+  pname = "hakuneko";
+  desktopName = "HakuNeko Desktop";
   meta = with lib; {
     description = "Manga & Anime Downloader";
     homepage = "https://sourceforge.net/projects/hakuneko/";
@@ -80,6 +25,30 @@ stdenv.mkDerivation rec {
     platforms = [
       "x86_64-linux"
       "i686-linux"
+      "x86_64-darwin"
+      # hakuneko has no arm64 macos build yet
     ];
   };
+  src = {
+    "x86_64-darwin" = fetchurl {
+      url = "https://github.com/manga-download/hakuneko/releases/download/v${version}/hakuneko-desktop_${version}_macos_amd64.dmg";
+      sha256 = "sha256-XuRVzi+bzr31mBgtzLRtv2ZjfXiSD85iZ7MOfbFw+Yc=";
+    };
+    "x86_64-linux" = fetchurl {
+      url = "https://github.com/manga-download/hakuneko/releases/download/v${version}/hakuneko-desktop_${version}_linux_amd64.deb";
+      sha256 = "06bb17d7a06bb0601053eaaf423f9176f06ff3636cc43ffc024438e1962dcd02";
+    };
+    "i686-linux" = fetchurl {
+      url = "https://github.com/manga-download/hakuneko/releases/download/v${version}/hakuneko-desktop_${version}_linux_i386.deb";
+      sha256 = "32017d26bafffaaf0a83dd6954d3926557014af4022a972371169c56c0e3d98b";
+    };
+  }."${stdenv.hostPlatform.system}";
+
+  package =
+    if stdenv.isLinux
+    then ./linux.nix
+    else ./darwin.nix;
+in
+callPackage package {
+    inherit src version meta pname desktopName;
 }
diff --git a/pkgs/tools/misc/hakuneko/linux.nix b/pkgs/tools/misc/hakuneko/linux.nix
new file mode 100644
index 000000000000..325d55d81558
--- /dev/null
+++ b/pkgs/tools/misc/hakuneko/linux.nix
@@ -0,0 +1,65 @@
+{ atomEnv
+, autoPatchelfHook
+, dpkg
+, fetchurl
+, makeDesktopItem
+, makeWrapper
+, udev
+, stdenv
+, lib
+, wrapGAppsHook
+, src
+, pname
+, meta
+, version
+, desktopName
+}:
+let
+  desktopItem = makeDesktopItem {
+    inherit desktopName;
+    genericName = "Manga & Anime Downloader";
+    categories = [ "Network" "FileTransfer" ];
+    exec = pname;
+    icon = pname + "-desktop";
+    name = pname + "-desktop";
+  };
+in
+stdenv.mkDerivation rec {
+  inherit pname version src meta;
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontPatchELF = true;
+  dontWrapGApps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+    wrapGAppsHook
+  ];
+
+  buildInputs = atomEnv.packages;
+
+  unpackPhase = ''
+    # The deb file contains a setuid binary, so 'dpkg -x' doesn't work here
+    dpkg --fsys-tarfile $src | tar --extract
+  '';
+
+  installPhase = ''
+    cp -R usr "$out"
+    # Overwrite existing .desktop file.
+    cp "${desktopItem}/share/applications/${pname}-desktop.desktop" \
+       "$out/share/applications/${pname}-desktop.desktop"
+  '';
+
+  runtimeDependencies = [
+    (lib.getLib udev)
+  ];
+
+  postFixup = ''
+    makeWrapper $out/lib/${pname}-desktop/${pname} $out/bin/${pname} \
+      "''${gappsWrapperArgs[@]}"
+  '';
+
+}
