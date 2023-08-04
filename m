From: "Faye Duxovni" <duxovni@duxovni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] standardnotes: 3.173.4 -> 3.173.20, stop using nixpkgs electron
Date: Fri, 04 Aug 2023 02:39:24 +0000
Message-ID: <247061.patch.74710589f146@nixpkgs.nixlore.dev>
In-Reply-To: <247061@nixpkgs.nixlore.dev>
References: <247061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247061/commits/74710589f146592e959d97bad0ca11848b49448c
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The switch to nixpkgs electron in #241831 seems to have broken text
highlighting (see #247053).
---
 .../editors/standardnotes/default.nix         | 51 ++++++++-----------
 .../editors/standardnotes/src.json            | 12 ++++-
 .../editors/standardnotes/update.nix          |  8 +--
 3 files changed, 35 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/editors/standardnotes/default.nix b/pkgs/applications/editors/standardnotes/default.nix
index 6e4354612e3f..e8686b88cb9f 100644
--- a/pkgs/applications/editors/standardnotes/default.nix
+++ b/pkgs/applications/editors/standardnotes/default.nix
@@ -1,45 +1,34 @@
-{ lib, stdenv, fetchurl, dpkg, makeWrapper, electron, libsecret
-, desktop-file-utils , callPackage }:
+{ callPackage, lib, stdenv, appimageTools, autoPatchelfHook, desktop-file-utils
+, fetchurl, libsecret  }:
 
 let
-
   srcjson = builtins.fromJSON (builtins.readFile ./src.json);
-
-  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
-
-in
-
-stdenv.mkDerivation rec {
-
+  version = srcjson.version;
   pname = "standardnotes";
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
-  src = fetchurl (srcjson.deb.${stdenv.hostPlatform.system} or throwSystem);
-
-  inherit (srcjson) version;
-
-  dontConfigure = true;
-
-  dontBuild = true;
+  src = fetchurl (srcjson.appimage.${stdenv.hostPlatform.system} or throwSystem);
 
-  nativeBuildInputs = [ makeWrapper dpkg desktop-file-utils ];
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
 
-  unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";
+  nativeBuildInputs = [ autoPatchelfHook desktop-file-utils ];
 
-  installPhase = ''
-    runHook preInstall
+in appimageTools.wrapType2 rec {
+  inherit pname version src;
 
-    mkdir -p $out/bin $out/share/standardnotes
-    cp -R usr/share/{applications,icons} $out/share
-    cp -R opt/Standard\ Notes/resources/app.asar $out/share/standardnotes/
+  extraPkgs = pkgs: with pkgs; [
+    libsecret
+  ];
 
-    makeWrapper ${electron}/bin/electron $out/bin/standardnotes \
-      --add-flags $out/share/standardnotes/app.asar \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret stdenv.cc.cc.lib ]}
+  extraInstallCommands = ''
+    chmod -R +w $out
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
 
     ${desktop-file-utils}/bin/desktop-file-install --dir $out/share/applications \
-      --set-key Exec --set-value standardnotes usr/share/applications/standard-notes.desktop
-
-    runHook postInstall
+      --set-key Exec --set-value ${pname} ${appimageContents}/standard-notes.desktop
+    ln -s ${appimageContents}/usr/share/icons $out/share
   '';
 
   passthru.updateScript = callPackage ./update.nix {};
@@ -54,6 +43,6 @@ stdenv.mkDerivation rec {
     license = licenses.agpl3;
     maintainers = with maintainers; [ mgregoire chuangzhu squalus ];
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
-    platforms = builtins.attrNames srcjson.deb;
+    platforms = builtins.attrNames srcjson.appimage;
   };
 }
diff --git a/pkgs/applications/editors/standardnotes/src.json b/pkgs/applications/editors/standardnotes/src.json
index 59c79721a6ef..41f9500238e3 100644
--- a/pkgs/applications/editors/standardnotes/src.json
+++ b/pkgs/applications/editors/standardnotes/src.json
@@ -1,5 +1,5 @@
 {
-  "version": "3.173.4",
+  "version": "3.173.20",
   "deb": {
     "x86_64-linux": {
       "url": "https://github.com/standardnotes/app/releases/download/%40standardnotes/desktop%403.173.4/standard-notes-3.173.4-linux-amd64.deb",
@@ -9,5 +9,15 @@
       "url": "https://github.com/standardnotes/app/releases/download/%40standardnotes/desktop%403.173.4/standard-notes-3.173.4-linux-arm64.deb",
       "hash": "sha512-yJ8yZK+RkPUzkjbscCXT5yv9BxeHGQsZsCrKwOJRdd/XbcVPnKWQm00JVZmMuz17d8rhm8Km/EW81JufZByM0Q=="
     }
+  },
+  "appimage": {
+    "x86_64-linux": {
+      "url": "https://github.com/standardnotes/app/releases/download/%40standardnotes/desktop%403.173.20/standard-notes-3.173.20-linux-x86_64.AppImage",
+      "hash": "sha512-NvdFt91FFIaaibUjfn5dfI/pbpeRrB/krhHIrbNGYV3uAtOrOh0PPqShp4UNQPzP0Itj3wnFVgNyKHZ9juvWUw=="
+    },
+    "aarch64-linux": {
+      "url": "https://github.com/standardnotes/app/releases/download/%40standardnotes/desktop%403.173.20/standard-notes-3.173.20-linux-arm64.AppImage",
+      "hash": "sha512-Md7y/9+luaBtjYgBb+oav+4JjyImrpM6D8vqA6b8jWKtf75hFIWhs+ug0IaYklZNooKlSIAsZuY92c+E8U9/iQ=="
+    }
   }
 }
diff --git a/pkgs/applications/editors/standardnotes/update.nix b/pkgs/applications/editors/standardnotes/update.nix
index ab8e472a324f..7b5f6616602b 100644
--- a/pkgs/applications/editors/standardnotes/update.nix
+++ b/pkgs/applications/editors/standardnotes/update.nix
@@ -31,7 +31,7 @@ writeScript "update-standardnotes" ''
   fi
 
   function getDownloadUrl() {
-    jq -r ".assets[] | select(.name==\"standard-notes-$newVersion-$1.deb\") | .browser_download_url" < "$jsonPath"
+    jq -r ".assets[] | select(.name==\"standard-notes-$newVersion-$1.AppImage\") | .browser_download_url" < "$jsonPath"
   }
 
   function setJsonKey() {
@@ -44,11 +44,11 @@ writeScript "update-standardnotes" ''
     url=$(getDownloadUrl "$upstreamPlatform")
     hash=$(nix-prefetch-url "$url" --type sha512)
     sriHash=$(nix hash to-sri --type sha512 $hash)
-    setJsonKey .deb[\""$nixPlatform"\"].url "$url"
-    setJsonKey .deb[\""$nixPlatform"\"].hash "$sriHash"
+    setJsonKey .appimage[\""$nixPlatform"\"].url "$url"
+    setJsonKey .appimage[\""$nixPlatform"\"].hash "$sriHash"
   }
 
-  updatePlatform x86_64-linux linux-amd64
+  updatePlatform x86_64-linux linux-x86_64
   updatePlatform aarch64-linux linux-arm64
   setJsonKey .version "$newVersion"
 ''
