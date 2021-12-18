From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vscode-with-extensions: allow extensions from user home
Date: Sat, 18 Dec 2021 17:06:51 +0000
Message-ID: <151219.patch.917e9dbca428@nixpkgs.nixlore.dev>
In-Reply-To: <151219@nixpkgs.nixlore.dev>
References: <151219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151219/commits/917e9dbca428bc7985d69849b32bfd7e3742e7e2
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix  |  9 +-
 pkgs/applications/editors/vscode/vscode.nix   |  1 +
 pkgs/applications/editors/vscode/vscodium.nix |  1 +
 .../editors/vscode/with-extensions.nix        | 95 ++++++++++++-------
 4 files changed, 69 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index f2c262ece95d..e1bba924a0c6 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -12,7 +12,7 @@
 
 # Attributes inherit from specific versions
 , version, src, meta, sourceRoot
-, executableName, longName, shortName, pname, updateScript
+, executableName, longName, shortName, pname, updateScript, extensionHomePath
 # sourceExecutableName is the name of the binary in the source archive, over
 # which we have no control
 , sourceExecutableName ? executableName
@@ -25,7 +25,12 @@ let
     inherit pname version src sourceRoot;
 
     passthru = {
-      inherit executableName longName tests updateScript;
+      inherit executableName longName shortName tests updateScript extensionHomePath;
+      userHomePath =
+        if stdenv.isDarwin then
+          "Library/Application Support/${shortName}/User"
+        else
+          ".config/${shortName}/User";
       fhs = fhs {};
       fhsWithPackages = f: fhs { additionalPkgs = f; };
     };
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 8990ef75a850..df0e62f1b832 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -30,6 +30,7 @@ in
     executableName = "code" + lib.optionalString isInsiders "-insiders";
     longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
     shortName = "Code" + lib.optionalString isInsiders " - Insiders";
+    extensionHomePath = ".vscode${lib.optionalString isInsiders "-insiders"}/extensions";
 
     src = fetchurl {
       name = "VSCode_${version}_${plat}.${archive_fmt}";
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 0ca39a728424..abcd37b269ba 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -37,6 +37,7 @@ in
     executableName = "codium";
     longName = "VSCodium";
     shortName = "vscodium";
+    extensionHomePath = ".vscode-oss/extensions";
 
     src = fetchurl {
       url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index 1c9c4be45631..cbbc47293167 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -1,6 +1,12 @@
-{ lib, stdenv, runCommand, buildEnv, vscode, makeWrapper
-, vscodeExtensions ? [] }:
-
+{ lib
+, stdenvNoCC
+, symlinkJoin
+, vscode
+, writeShellScript
+, vscodeExtensions ? [ ]
+, allowUserExtensions ? true
+, mergerfs ? null
+}:
 /*
   `vscodeExtensions`
    :  A set of vscode extensions to be installed alongside the editor. Here's a an
@@ -41,46 +47,65 @@
       extensions as its `--extensions-dir`.
 */
 
-let
-  inherit (vscode) executableName longName;
-  wrappedPkgVersion = lib.getVersion vscode;
-  wrappedPkgName = lib.removeSuffix "-${wrappedPkgVersion}" vscode.name;
+# When no extensions are requested, we simply don't build
+
+if allowUserExtensions && vscodeExtensions == [ ] then vscode else
 
-  combinedExtensionsDrv = buildEnv {
+let
+  # if vscode is itself another vscode-with-extensions we avoid to build it too
+  _vscode = vscode.vscode or vscode;
+  combinedExtensionsDrv = symlinkJoin {
     name = "vscode-extensions";
-    paths = vscodeExtensions;
+    paths = map
+      (p: "${p}/share/vscode/extensions")
+      (vscodeExtensions ++ vscode.vscodeExtensions or [ ]);
   };
-
-  extensionsFlag = lib.optionalString (vscodeExtensions != []) ''
-    --add-flags "--extensions-dir ${combinedExtensionsDrv}/share/vscode/extensions"
+  setExtDir = ''
+    extensionsDir="${combinedExtensionsDrv}"
   '';
 in
 
-# When no extensions are requested, we simply redirect to the original
-# non-wrapped vscode executable.
-runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}" {
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ vscode ];
+stdenvNoCC.mkDerivation rec {
   dontPatchELF = true;
   dontStrip = true;
-  meta = vscode.meta;
-} (if stdenv.isDarwin then ''
-  mkdir -p $out/bin/
-  mkdir -p "$out/Applications/${longName}.app/Contents/MacOS"
+  pname = "${vscode.pname}-with-extensions";
 
-  for path in PkgInfo Frameworks Resources _CodeSignature Info.plist; do
-    ln -s "${vscode}/Applications/${longName}.app/Contents/$path" "$out/Applications/${longName}.app/Contents/"
-  done
+  vscode = _vscode;
+  inherit (vscode)
+    meta extensionHomePath executableName
+    longName shortName userHomePath version;
+  passthru = {
+    inherit vscodeExtensions;
+  };
 
-  makeWrapper "${vscode}/bin/${executableName}" "$out/bin/${executableName}" ${extensionsFlag}
-  makeWrapper "${vscode}/Applications/${longName}.app/Contents/MacOS/Electron" "$out/Applications/${longName}.app/Contents/MacOS/Electron" ${extensionsFlag}
-'' else ''
-  mkdir -p "$out/bin"
-  mkdir -p "$out/share/applications"
-  mkdir -p "$out/share/pixmaps"
+  passAsFile = [ "buildCommand" ];
+  buildCommand = ''
+    mkVscWrapper()(
+      o="$out/$1"
+      install -Dm0777 "${writeShellScript "vsc-wrapper" (
+        if allowUserExtensions then ''
+          homeExt="$HOME/${extensionHomePath}"
+          mkdir -p "$homeExt"
+          extensionsDir="$(mktemp -dp ''${XDG_RUNTIME_DIR:-''${TEMPDIR:-/tmp}})"
+          ${mergerfs}/bin/mergerfs \
+            -o use_ino,cache.files=partial,dropcacheonclose=true,category.create=mfs \
+            "${combinedExtensionsDrv}=RO:$homeExt=RW" "$extensionsDir" \
+            || ${setExtDir}
+      '' else setExtDir)}" "$o"
+      echo exec "$vscode/$1" '--extensions-dir $extensionsDir "$@"' >> "$o"
+    )
+    mkVscWrapper "bin/$executableName"
+  '' + (if stdenvNoCC.isDarwin then ''
+    mkVscWrapper "Applications/$longName.app/Contents/MacOS/Electron"
+    for path in PkgInfo Frameworks Resources _CodeSignature Info.plist; do
+      ln -s "$vscode/Applications/$longName.app/Contents/$path" "$out/Applications/$longName.app/Contents/"
+    done
+  '' else ''
+    mkdir -p "$out/share/applications"
+    mkdir -p "$out/share/pixmaps"
 
-  ln -sT "${vscode}/share/pixmaps/code.png" "$out/share/pixmaps/code.png"
-  ln -sT "${vscode}/share/applications/${executableName}.desktop" "$out/share/applications/${executableName}.desktop"
-  ln -sT "${vscode}/share/applications/${executableName}-url-handler.desktop" "$out/share/applications/${executableName}-url-handler.desktop"
-  makeWrapper "${vscode}/bin/${executableName}" "$out/bin/${executableName}" ${extensionsFlag}
-'')
+    ln -sT "$vscode/share/pixmaps/code.png" "$out/share/pixmaps/code.png"
+    ln -sT "$vscode/share/applications/$executableName.desktop" "$out/share/applications/$executableName.desktop"
+    ln -sT "$vscode/share/applications/$executableName-url-handler.desktop" "$out/share/applications/$executableName-url-handler.desktop"
+  '');
+}
