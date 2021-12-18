From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vscode-with-extensions: further build optimizations
Date: Sat, 18 Dec 2021 17:06:55 +0000
Message-ID: <151219.patch.65dd4bcf78f9@nixpkgs.nixlore.dev>
In-Reply-To: <151219@nixpkgs.nixlore.dev>
References: <151219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151219/commits/65dd4bcf78f9ec63b6fe198a3c53698fbbdb1428
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/with-extensions.nix        | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index 24c36ed48aa7..724e5e5c0973 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -57,14 +57,16 @@ assert lib.assertOneOf "mountPosition" mountPosition [ "above" "below" "none" ];
 if mountPosition != "none" && vscodeExtensions == [ ] then vscode else
 
 let
+  # avoiding a mountpoint if the wrapped vscode-with-extensions
+  # do not take extensions from $VSCODE_EXTENSIONS
+  pos = if vscode.mountPosition or "" == "none" then "none" else mountPosition;
   # if vscode is itself another vscode-with-extensions we avoid to build it too
-  canFlatten = mountPosition == vscode.mountPosition or "" && vscode ? vscodeExtensions && vscode ? vscode;
+  canFlatten = (pos == "none" || pos == vscode.mountPosition or "") && vscode ? vscodeExtensions && vscode ? vscode;
   _vscode = if canFlatten then vscode.vscode else vscode;
+  exts = vscodeExtensions ++ (lib.optionals (canFlatten && mountPosition != "none") vscode.vscodeExtensions);
   combinedExtensionsDrv = symlinkJoin {
     name = "vscode-extensions";
-    paths = map
-      (p: "${p}/share/vscode/extensions")
-      (vscodeExtensions ++ (lib.optionals canFlatten vscode.vscodeExtensions));
+    paths = map (p: "${p}/share/vscode/extensions") exts;
   };
   setExtDir = ''
     export VSCODE_EXTENSIONS="${combinedExtensionsDrv}"
@@ -81,15 +83,16 @@ stdenvNoCC.mkDerivation rec {
     meta extensionHomePath executableName
     longName shortName userHomePath version;
   passthru = {
-    inherit vscodeExtensions mountPosition;
+    mountPosition = pos;
+    vscodeExtensions = exts;
   };
 
   passAsFile = [ "buildCommand" "vscSh" ];
-  vscSh = if mountPosition == "none" then setExtDir else ''
+  vscSh = "#!${runtimeShell}\n" + (if pos == "none" then setExtDir else ''
     homeExt="''${VSCODE_EXTENSIONS:-$HOME/${extensionHomePath}}"
     mkdir -p "$homeExt"
     # assume $out is unique enough it can replace a tmpdir suffix
-    export VSCODE_EXTENSIONS="''${XDG_RUNTIME_DIR:-''${TEMPDIR:-/tmp}/$UID}@out@"
+    export VSCODE_EXTENSIONS="''${XDG_RUNTIME_DIR:-''${TEMPDIR:-/tmp}/users/$UID}@out@"
     # avoid remounting after closing and reopening vscode
     if ! mountpoint -q "$VSCODE_EXTENSIONS"
     then
@@ -97,18 +100,17 @@ stdenvNoCC.mkDerivation rec {
       ${mergerfs}/bin/mergerfs \
         -o use_ino,cache.files=partial,dropcacheonclose=true,category.create=mfs \
         ${
-          if mountPosition =="above" then
+          if pos =="above" then
             ''"${combinedExtensionsDrv}=RO:$homeExt=RW"''
           else
             ''"$homeExt=RW:${combinedExtensionsDrv}=RO"''
         } "$VSCODE_EXTENSIONS" || ${setExtDir}
     fi
-  '';
+  '');
   buildCommand = ''
     mkVscWrapper()(
       o="$out/$1"
       install -Dm0777 "$vscShPath" "$o"
-      sed -i "1i#! ${runtimeShell}\n" "$o"
       echo exec "$vscode/$1" '"$@"' >> "$o"
       substituteInPlace "$o" --subst-var out
     )
