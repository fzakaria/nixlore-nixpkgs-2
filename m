From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] java-language-server: use makeWrapper
Date: Fri, 23 Jul 2021 17:38:33 +0000
Message-ID: <131262.patch.ddfa64645f09@nixpkgs.nixlore.dev>
In-Reply-To: <131262@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262/commits/ddfa64645f097b22d2a6a6eec8f1352c9088e854
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/java/java-language-server/default.nix      | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
index 16df64922e62..6e18bf55f7cd 100644
--- a/pkgs/development/tools/java/java-language-server/default.nix
+++ b/pkgs/development/tools/java/java-language-server/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchFromGitHub
-, jdk, maven, runtimeShell
+, jdk, maven
+, runtimeShell, makeWrapper
 }:
 
 let
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
   };
 
 
-  nativeBuildInputs = [ maven jdk ];
+  nativeBuildInputs = [ maven jdk makeWrapper ];
 
   dontConfigure = true;
   buildPhase = ''
@@ -79,13 +80,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/java/java-language-server
     cp -r dist/classpath dist/*${platform}* $out/share/java/java-language-server
 
-    mkdir -p $out/bin
     # a link is not used as lang_server_${platform}.sh makes use of "dirname $0" to access other files
-    cat << _EOF > $out/bin/java-language-server
-    #!${runtimeShell}
-    $out/share/java/java-language-server/lang_server_${platform}.sh "\$@"
-    _EOF
-    chmod +x $out/bin/java-language-server
+    makeWrapper $out/share/java/java-language-server/lang_server_${platform}.sh $out/bin/java-language-server
 
     runHook postInstall
   '';
