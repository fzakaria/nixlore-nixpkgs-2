From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpexs: rename to jpexs-ffdec
Date: Sat, 10 Oct 2020 17:48:14 +0000
Message-ID: <100165.patch.cd89d287b9da@nixpkgs.nixlore.dev>
In-Reply-To: <100165@nixpkgs.nixlore.dev>
References: <100165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100165/commits/cd89d287b9da7f01e2577a75cc3feff25404fb00
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/jpexs-ffdec/default.nix | 57 +++++++++++++++++++
 pkgs/development/tools/jpexs/default.nix      | 57 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 58 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/development/tools/jpexs-ffdec/default.nix
 delete mode 100644 pkgs/development/tools/jpexs/default.nix

diff --git a/pkgs/development/tools/jpexs-ffdec/default.nix b/pkgs/development/tools/jpexs-ffdec/default.nix
new file mode 100644
index 000000000000..cd3e772f4855
--- /dev/null
+++ b/pkgs/development/tools/jpexs-ffdec/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, fetchzip, makeWrapper, makeDesktopItem, jdk8 }:
+
+stdenv.mkDerivation rec {
+  pname = "jpexs-ffdec";
+  version = "11.3.0";
+
+  src = fetchzip {
+    url = "${meta.homepage}/releases/download/version${version}/ffdec_${version}.zip";
+    sha256 = "0d1xmq21vdpn0glwfzr00s62ic8jynmgmgxl0m1834xqf3ma0ihv";
+    stripRoot = false;
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/{ffdec,icons/hicolor/512x512/apps}
+
+    cp ffdec.jar $out/share/ffdec
+    cp -r lib $out/share/ffdec
+    cp icon.png $out/share/icons/hicolor/512x512/apps/ffdec.png
+    cp -r ${desktopItem}/share/applications $out/share
+
+    makeWrapper ${jdk8}/bin/java $out/bin/ffdec \
+      --add-flags "-jar $out/share/ffdec/ffdec.jar"
+  '';
+
+  desktopItem = makeDesktopItem rec {
+    name = "ffdec";
+    exec = name;
+    icon = name;
+    desktopName = "JPEXS Free Flash Decompiler";
+    genericName = "Flash Decompiler";
+    comment = meta.description;
+    categories = "Development;Java;";
+    extraEntries = ''
+      StartupWMClass=com-jpexs-decompiler-flash-gui-Main
+    '';
+  };
+
+  meta = with stdenv.lib; {
+    description = "Flash SWF decompiler and editor";
+    longDescription = ''
+      Open-source Flash SWF decompiler and editor. Extract resources,
+      convert SWF to FLA, edit ActionScript, replace images, sounds,
+      texts or fonts.
+    '';
+    homepage = "https://github.com/jindrapetrik/jpexs-decompiler";
+    license = licenses.gpl3;
+    platforms = jdk8.meta.platforms;
+    maintainers = with maintainers; [ samuelgrf ];
+  };
+}
diff --git a/pkgs/development/tools/jpexs/default.nix b/pkgs/development/tools/jpexs/default.nix
deleted file mode 100644
index 87bba3847b55..000000000000
--- a/pkgs/development/tools/jpexs/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ stdenv, fetchzip, makeWrapper, makeDesktopItem, jdk8 }:
-
-stdenv.mkDerivation rec {
-  pname = "jpexs";
-  version = "11.3.0";
-
-  src = fetchzip {
-    url = "${meta.homepage}/releases/download/version${version}/ffdec_${version}.zip";
-    sha256 = "0d1xmq21vdpn0glwfzr00s62ic8jynmgmgxl0m1834xqf3ma0ihv";
-    stripRoot = false;
-  };
-
-  dontBuild = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    mkdir -p $out/share/{ffdec,icons/hicolor/512x512/apps}
-
-    cp ffdec.jar $out/share/ffdec
-    cp -r lib $out/share/ffdec
-    cp icon.png $out/share/icons/hicolor/512x512/apps/ffdec.png
-    cp -r ${desktopItem}/share/applications $out/share
-
-    makeWrapper ${jdk8}/bin/java $out/bin/ffdec \
-      --add-flags "-jar $out/share/ffdec/ffdec.jar"
-  '';
-
-  desktopItem = makeDesktopItem rec {
-    name = "ffdec";
-    exec = name;
-    icon = name;
-    desktopName = "JPEXS Free Flash Decompiler";
-    genericName = "Flash Decompiler";
-    comment = meta.description;
-    categories = "Development;Java;";
-    extraEntries = ''
-      StartupWMClass=com-jpexs-decompiler-flash-gui-Main
-    '';
-  };
-
-  meta = with stdenv.lib; {
-    description = "Flash SWF decompiler and editor";
-    longDescription = ''
-      Open-source Flash SWF decompiler and editor. Extract resources,
-      convert SWF to FLA, edit ActionScript, replace images, sounds,
-      texts or fonts.
-    '';
-    homepage = "https://github.com/jindrapetrik/jpexs-decompiler";
-    license = licenses.gpl3;
-    platforms = jdk8.meta.platforms;
-    maintainers = with maintainers; [ samuelgrf ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fece12b72728..1affd1c1faae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11232,7 +11232,7 @@ in
 
   jenkins-job-builder = with python3Packages; toPythonApplication jenkins-job-builder;
 
-  jpexs = callPackage ../development/tools/jpexs { };
+  jpexs-ffdec = callPackage ../development/tools/jpexs-ffdec { };
 
   julius = callPackage ../games/julius { };
 
