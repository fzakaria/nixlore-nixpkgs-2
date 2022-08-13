From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] ghidra: fix CVE-2021-44228
Date: Sat, 13 Aug 2022 14:57:25 +0000
Message-ID: <186456.patch.c22696472315@nixpkgs.nixlore.dev>
In-Reply-To: <186456@nixpkgs.nixlore.dev>
References: <186456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186456/commits/c226964723154825f564c78c1a2624fccb20b86d
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 0c82b09472cc..004c0524a71a 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, fetchMavenArtifact
 , fetchzip
 , lib
 , makeWrapper
@@ -10,6 +11,19 @@
 }:
 
 let
+  log4j-api = fetchMavenArtifact {
+    groupId = "org.apache.logging.log4j";
+    artifactId = "log4j-api";
+    version = "2.15.0";
+    sha256 = "0m8admb2sbcjj9p54r516zczyb09qg4al36gd6p6sj85irz3xhy8";
+  };
+
+  log4j-core = fetchMavenArtifact {
+    groupId = "org.apache.logging.log4j";
+    artifactId = "log4j-core";
+    version = "2.15.0";
+    sha256 = "02r2d95dv7dhfh24p41bap4yam0j6q6n4gpkyjsbfwari498b6j1";
+  };
 
   pkg_path = "$out/lib/ghidra";
 
@@ -58,6 +72,10 @@ in stdenv.mkDerivation rec {
       mkdir -pv "$out/share/icons/hicolor/$res/apps"
       mv "$f" "$out/share/icons/hicolor/$res/apps/ghidra.png"
     done;
+
+    # workaround for CVE-2021-44228
+    rm -f $out/lib/ghidra/Ghidra/Framework/Generic/lib/{log4j-api-2.12.1.jar,log4j-core-2.12.1.jar}
+    cp ${log4j-api}/share/java/*.jar ${log4j-core}/share/java/*.jar $out/lib/ghidra/Ghidra/Framework/Generic/lib
   '';
 
   postFixup = ''
