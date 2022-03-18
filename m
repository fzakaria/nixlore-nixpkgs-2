From: "Jakub Darul" <daruljakub@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zap: refactor wrapper to avoid double escaping
Date: Fri, 18 Mar 2022 21:21:38 +0000
Message-ID: <164777.patch.2bd4e236941f@nixpkgs.nixlore.dev>
In-Reply-To: <164777@nixpkgs.nixlore.dev>
References: <164777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164777/commits/2bd4e236941f04d26e7e51fa838b4290dbb23f9a
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zap/default.nix | 44 +++++++++++++--------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 6833cc8d2be6..169226cc3d64 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -1,7 +1,25 @@
-{ lib, stdenv, fetchurl, jre, runtimeShell }:
+{ lib, stdenv, fetchurl, jre, runtimeShell, writeScriptBin }:
 
-stdenv.mkDerivation rec {
+let
   pname = "zap";
+  # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
+  version_tag = "2010000";
+  # Copying config and adding version tag before first use to avoid permission
+  # issues if zap tries to copy config on it's own.
+  runner = writeScriptBin "zap" ''
+    #!${runtimeShell}
+    export PATH="${lib.makeBinPath [ jre ]}:$PATH"
+    export JAVA_HOME='${jre}'
+    if ! [ -f "$HOME/.ZAP/config.xml" ];then
+      mkdir -p "$HOME/.ZAP"
+      head -n 2 deriv_folder/share/${pname}/xml/config.xml > "$HOME/.ZAP/config.xml"
+      echo "<version>${version_tag}</version>" >> "$HOME/.ZAP/config.xml"
+      tail -n +3 deriv_folder/share/${pname}/xml/config.xml >> "$HOME/.ZAP/config.xml"
+    fi
+    exec "deriv_folder/share/${pname}/zap.sh"  "$@"'';
+in
+stdenv.mkDerivation rec {
+  inherit pname;
   version = "2.11.1";
   src = fetchurl {
     url = "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";
@@ -10,29 +28,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ jre ];
 
-  # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
-  version_tag = "2010000";
-
-  # Copying config and adding version tag before first use to avoid permission
-  # issues if zap tries to copy config on it's own.
   installPhase = ''
     mkdir -p "$out/bin" "$out/share"
     cp -pR . "$out/share/${pname}/"
-
-    cat >> "$out/bin/${pname}" << EOF
-    #!${runtimeShell}
-    export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
-    export JAVA_HOME='${jre}'
-    if ! [ -f "\$HOME/.ZAP/config.xml" ];then
-      mkdir -p "\$HOME/.ZAP"
-      head -n 2 $out/share/${pname}/xml/config.xml > "\$HOME/.ZAP/config.xml"
-      echo "<version>${version_tag}</version>" >> "\$HOME/.ZAP/config.xml"
-      tail -n +3 $out/share/${pname}/xml/config.xml >> "\$HOME/.ZAP/config.xml"
-    fi
-    exec "$out/share/${pname}/zap.sh"  "\$@"
-    EOF
-
-    chmod u+x  "$out/bin/${pname}"
+    cp "${runner}/bin/${pname}" "$out/bin/${pname}"
+    substituteInPlace "$out/bin/${pname}" --replace "deriv_folder" "$out"
   '';
 
   meta = with lib; {
