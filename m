From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: add darwin support
Date: Mon, 12 Sep 2022 05:12:03 +0000
Message-ID: <190876.patch.0483e5266bdc@nixpkgs.nixlore.dev>
In-Reply-To: <190876@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876/commits/0483e5266bdca3697ef797c17503e51c8836f509
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinny-desktop/darwin.nix                  | 30 ++++++++
 .../cinny-desktop/default.nix                 | 68 +++++++++----------
 .../cinny-desktop/linux.nix                   | 49 +++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++-
 4 files changed, 117 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/cinny-desktop/darwin.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix

diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/darwin.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/darwin.nix
new file mode 100644
index 000000000000..aeafd0776d8f
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/cinny-desktop/darwin.nix
@@ -0,0 +1,30 @@
+{ pname
+, version
+, src
+, meta
+, stdenvNoCC
+, undmg
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit pname version src meta;
+
+  sourceRoot = "Cinny.app";
+
+  nativeBuildInputs = [
+    undmg
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{Applications/Cinny.app,bin}
+    cp -r ./* $out/Applications/Cinny.app
+    ln -s $out/Applications/Cinny.app/Contents/MacOS/Cinny $out/bin
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
index d5d47cda3385..00b84be11d35 100644
--- a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
@@ -1,46 +1,40 @@
-{ stdenv
-, lib
-, dpkg
+{ lib
+, stdenvNoCC
+, callPackage
 , fetchurl
-, autoPatchelfHook
-, glib-networking
-, openssl
-, webkitgtk
-, wrapGAppsHook
 }:
 
-stdenv.mkDerivation rec {
-  name = "cinny-desktop";
+let
   version = "2.1.3";
 
-  src = fetchurl {
-    url = "https://github.com/cinnyapp/cinny-desktop/releases/download/v${version}/Cinny_desktop-x86_64.deb";
-    sha256 = "sha256-fUnWGnulj/515aEdd+rCy/LGLLAs2yAOOBUn9K1LhNs=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-  ];
+  mkPackage = path: src: callPackage path {
+    pname = "cinny-desktop";
+    inherit version src;
 
-  buildInputs = [
-    glib-networking
-    openssl
-    webkitgtk
-    wrapGAppsHook
-  ];
-
-  unpackCmd = "dpkg-deb -x $curSrc source";
+    meta = with lib; {
+      description = "Yet another matrix client for desktop";
+      homepage = "https://github.com/cinnyapp/cinny-desktop";
+      mainProgram = "cinny";
+      license = licenses.mit;
+      platforms = lib.attrNames systems;
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      maintainers = with maintainers; [
+        aveltras
+        ivar
+      ];
+    };
+  };
 
-  installPhase = "mv usr $out";
+  systems = {
+    x86_64-linux = mkPackage ./linux.nix (fetchurl {
+      url = "https://github.com/cinnyapp/cinny-desktop/releases/download/v${version}/Cinny_desktop-x86_64.deb";
+      sha256 = "sha256-fUnWGnulj/515aEdd+rCy/LGLLAs2yAOOBUn9K1LhNs=";
+    });
 
-  meta = with lib; {
-    description = "Yet another matrix client for desktop";
-    homepage = "https://github.com/cinnyapp/cinny-desktop";
-    maintainers = [ maintainers.aveltras ];
-    license = licenses.mit;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = platforms.linux;
-    mainProgram = "cinny";
+    x86_64-darwin = mkPackage ./darwin.nix (fetchurl {
+      url = "https://github.com/cinnyapp/cinny-desktop/releases/download/v${version}/Cinny_desktop-x86_64.dmg";
+      sha256 = "sha256-f9JQn5BKHluXLi89aUHuRde757Kk211w4s61tRmkNew=";
+    });
   };
-}
+in
+systems.${stdenvNoCC.hostPlatform.system} or (throw "unsupported platform ${stdenvNoCC.hostPlatform.system}")
diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix
new file mode 100644
index 000000000000..3cabecbf3cf0
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix
@@ -0,0 +1,49 @@
+{ pname
+, version
+, src
+, meta
+, stdenvNoCC
+, makeWrapper
+, autoPatchelfHook
+, wrapGAppsHook
+, dpkg
+, glib-networking
+, openssl
+, webkitgtk
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit pname version src meta;
+
+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    glib-networking
+    openssl
+    webkitgtk
+  ];
+
+  unpackCmd = "dpkg-deb -x $src source";
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r usr $out
+
+    # Environment variable fixes a blank window on nvidia:
+    # https://github.com/tauri-apps/tauri/issues/4315#issuecomment-1207755694
+    wrapProgram $out/bin/cinny \
+      --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \
+      ''${gappsWrapperArgs[@]}
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce4a69104f56..6fd3c7bcb239 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3287,7 +3287,13 @@ with pkgs;
 
   cinny = callPackage ../applications/networking/instant-messengers/cinny { stdenv = stdenvNoCC; };
 
-  cinny-desktop = callPackage ../applications/networking/instant-messengers/cinny-desktop { };
+  cinny-desktop = import ../applications/networking/instant-messengers/cinny-desktop {
+    inherit
+      lib
+      stdenvNoCC
+      callPackage
+      fetchurl;
+  };
 
   ckbcomp = callPackage ../tools/X11/ckbcomp { };
 
