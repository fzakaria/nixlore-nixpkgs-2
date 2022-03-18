From: "Jakub Darul" <daruljakub@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zap: refactor - replace writeScriptBin with writeShellApplication
Date: Fri, 18 Mar 2022 21:21:39 +0000
Message-ID: <164777.patch.1391f58735b1@nixpkgs.nixlore.dev>
In-Reply-To: <164777@nixpkgs.nixlore.dev>
References: <164777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164777/commits/1391f58735b1a3dd466000cb31b75ca754a65f14
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zap/default.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 169226cc3d64..ddd698543bfc 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, jre, runtimeShell, writeScriptBin }:
+{ lib, stdenv, fetchurl, jre, writeShellApplication }:
 
 let
   pname = "zap";
@@ -6,17 +6,19 @@ let
   version_tag = "2010000";
   # Copying config and adding version tag before first use to avoid permission
   # issues if zap tries to copy config on it's own.
-  runner = writeScriptBin "zap" ''
-    #!${runtimeShell}
-    export PATH="${lib.makeBinPath [ jre ]}:$PATH"
-    export JAVA_HOME='${jre}'
-    if ! [ -f "$HOME/.ZAP/config.xml" ];then
-      mkdir -p "$HOME/.ZAP"
-      head -n 2 deriv_folder/share/${pname}/xml/config.xml > "$HOME/.ZAP/config.xml"
-      echo "<version>${version_tag}</version>" >> "$HOME/.ZAP/config.xml"
-      tail -n +3 deriv_folder/share/${pname}/xml/config.xml >> "$HOME/.ZAP/config.xml"
-    fi
-    exec "deriv_folder/share/${pname}/zap.sh"  "$@"'';
+  runner = writeShellApplication {
+    name = pname;
+    runtimeInputs = [ jre ];
+    text = ''
+      export JAVA_HOME='${jre}'
+      if ! [ -f "$HOME/.ZAP/config.xml" ];then
+        mkdir -p "$HOME/.ZAP"
+        head -n 2 deriv_folder/share/${pname}/xml/config.xml > "$HOME/.ZAP/config.xml"
+        echo "<version>${version_tag}</version>" >> "$HOME/.ZAP/config.xml"
+        tail -n +3 deriv_folder/share/${pname}/xml/config.xml >> "$HOME/.ZAP/config.xml"
+      fi
+      exec "deriv_folder/share/${pname}/zap.sh"  "$@"'';
+  };
 in
 stdenv.mkDerivation rec {
   inherit pname;
