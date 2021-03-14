From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] added correct mac and windows archives
Date: Sun, 14 Mar 2021 17:54:52 +0000
Message-ID: <116334.patch.d7c6e030861a@nixpkgs.nixlore.dev>
In-Reply-To: <116334@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334/commits/d7c6e030861a8aec3a0d27dbd29739064f355aca
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/grakn/grakn.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
index 3c55bd89e83d..d836c1fb533a 100644
--- a/pkgs/servers/grakn/grakn.nix
+++ b/pkgs/servers/grakn/grakn.nix
@@ -1,15 +1,31 @@
-{ stdenv, openjdk, fetchurl, graknHome?"~/.grakn_home"}:
+{ stdenv, openjdk, fetchurl, graknHome?"~/.grakn_home", fetchzip}:
 let graknDir = "grakn-core-all-linux-2.0.0-alpha-9";
 in
 stdenv.mkDerivation rec {
     pname = "grakn";
     version = "1.8.4";
 
-    src = builtins.fetchTarball {
+    linuxSrc = builtins.fetchTarball {
         url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-linux-2.0.0-alpha-9.tar.gz";
         sha256 = "04g5n6nhffs1gc8gzmrblz6sv74sgi9c9vk6b3dsh2133zm8h8mk";
     };
 
+    windowsSrc = fetchzip {
+        url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-windows-2.0.0-alpha-9.zip";
+        sha256 = "05gzpxwyscj63lqcl2nydfzqq7911a0wai2gm6hzqjqdadl9r363";
+    };
+ 
+    macSrc = fetchzip {
+        url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-mac-2.0.0-alpha-9.zip";
+        sha256 = "1w51anjd1gwsjqawjkd6yx4m0z5vd1cryap2i30ysm5jca8afn5j";
+    };
+
+    src = if stdenv.hostPlatform.isWindows
+            then windowsSrc
+            else if stdenv.isDarwin 
+                then macSrc
+                else linuxSrc ;
+
     buildDepends = [ openjdk ];
     buildPhase = ''
         graknFile=./${graknDir}/grakn
