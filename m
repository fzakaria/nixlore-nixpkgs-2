From: "Greg Warner" <gdwarner@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] logseq: add darwin platform
Date: Tue, 13 Sep 2022 17:02:55 +0000
Message-ID: <191091.patch.eaf9f1f74966@nixpkgs.nixlore.dev>
In-Reply-To: <191091@nixpkgs.nixlore.dev>
References: <191091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191091/commits/eaf9f1f74966e4bde0ca0abb529dd9725138e691
X-GitHub-Login: gdw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/logseq/default.nix | 110 +++++++++++++---------
 1 file changed, 68 insertions(+), 42 deletions(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index 13d8ee513e09..7f9afcb2a4e5 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -1,59 +1,85 @@
-{ lib, stdenv, fetchurl, appimageTools, makeWrapper, electron, git }:
+{ lib, stdenv, fetchurl, appimageTools, makeWrapper, autoPatchelfHook, electron
+, git, curl, expat, gcc, openssl, undmg, zlib }:
+let
+  inherit (stdenv.hostPlatform) system;
+
+  throwSystem = throw "Unsupported system: ${system}";
 
-stdenv.mkDerivation rec {
   pname = "logseq";
   version = "0.8.5";
 
-  src = fetchurl {
-    url = "https://github.com/logseq/logseq/releases/download/${version}/logseq-linux-x64-${version}.AppImage";
-    sha256 = "sha256-1nvkjucMRAwpqg2LI+1UrICMLzSd6t0yGnYdCUNQslU=";
-    name = "${pname}-${version}.AppImage";
+  meta = with lib; {
+    description =
+      "A local-first, non-linear, outliner notebook for organizing and sharing your personal knowledge base";
+    homepage = "https://github.com/logseq/logseq";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ weihua ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname src version;
-  };
+  src =
+    let base = "https://github.com/logseq/logseq/releases/download/${version}";
+    in {
+      x86_64-linux = fetchurl {
+        url = "${base}/logseq-linux-x64-${version}.AppImage";
+        sha256 = "sha256-1nvkjucMRAwpqg2LI+1UrICMLzSd6t0yGnYdCUNQslU=";
+      };
+      x86_64-darwin = fetchurl {
+        url = "${base}/logseq-darwin-x64-${version}.dmg";
+        sha256 = "sha256-YV4aQj1lU5EsOxumf4hU3euZkM/U4PzlC4A2X92qbnU=";
+      };
+    }.${system} or throwSystem;
+
+  darwin = stdenv.mkDerivation {
+    inherit pname version src meta;
 
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
+    passthru.updateScript = ./update.sh;
 
-  nativeBuildInputs = [ makeWrapper ];
+    nativeBuildInputs = [ undmg ];
 
-  installPhase = ''
-    runHook preInstall
+    sourceRoot = "Logseq.app";
 
-    mkdir -p $out/bin $out/share/${pname} $out/share/applications
-    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
-    cp -a ${appimageContents}/Logseq.desktop $out/share/applications/${pname}.desktop
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/Applications/Logseq.app
+      cp -R . $out/Applications/Logseq.app
+      runHook postInstall
+    '';
+  };
 
-    # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
-    chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite/git
-    chmod +w $out/share/${pname}/resources/app/node_modules/dugite
-    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
-    chmod -w $out/share/${pname}/resources/app/node_modules/dugite
+  linux = stdenv.mkDerivation rec {
+    inherit pname version src meta;
 
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace Exec=Logseq Exec=${pname} \
-      --replace Icon=Logseq Icon=$out/share/${pname}/resources/app/icons/logseq.png
+    appimageContents = appimageTools.extract {
+      name = "${pname}-${version}";
+      inherit src;
+    };
 
-    runHook postInstall
-  '';
+    dontUnpack = true;
+    dontConfigure = true;
+    dontBuild = true;
 
-  postFixup = ''
-    # set the env "LOCAL_GIT_DIRECTORY" for dugite so that we can use the git in nixpkgs
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
-      --set "LOCAL_GIT_DIRECTORY" ${git} \
-      --add-flags $out/share/${pname}/resources/app
-  '';
+    nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
+    buildInputs = [ stdenv.cc.cc curl expat openssl zlib ];
 
-  passthru.updateScript = ./update.sh;
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin $out/share/${pname} $out/share/applications
+      cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
+      cp -a ${appimageContents}/Logseq.desktop $out/share/applications/${pname}.desktop
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace Exec=Logseq Exec=${pname} \
+        --replace Icon=Logseq Icon=$out/share/${pname}/resources/app/icons/logseq.png
+      runHook postInstall
+    '';
+
+    postFixup = ''
+      makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+        --prefix PATH : ${lib.makeBinPath [ git ]} \
+        --add-flags $out/share/${pname}/resources/app
+    '';
+
+    passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
-    description = "A local-first, non-linear, outliner notebook for organizing and sharing your personal knowledge base";
-    homepage = "https://github.com/logseq/logseq";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ weihua ];
-    platforms = [ "x86_64-linux" ];
   };
-}
+in if stdenv.isDarwin then darwin else linux
