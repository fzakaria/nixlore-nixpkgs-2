From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu: set `meta.sourceProvenance`
Date: Sat, 10 Jun 2023 01:09:23 +0000
Message-ID: <236956.patch.4232f8fdf851@nixpkgs.nixlore.dev>
In-Reply-To: <236956@nixpkgs.nixlore.dev>
References: <236956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236956/commits/4232f8fdf851d31586a85f1b7a434eee17669eae
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the Azul Zulu tarballs/zips contain JVM bytecode (class files) and
native code (shared objects)
---
 pkgs/development/compilers/zulu/8.nix       | 1 +
 pkgs/development/compilers/zulu/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/zulu/8.nix b/pkgs/development/compilers/zulu/8.nix
index 9780dac344b1..ed4d529ebd51 100644
--- a/pkgs/development/compilers/zulu/8.nix
+++ b/pkgs/development/compilers/zulu/8.nix
@@ -106,6 +106,7 @@ in stdenv.mkDerivation {
 
   meta = with lib; {
     homepage = "https://www.azul.com/products/zulu/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode binaryNativeCode ];
     license = licenses.gpl2;
     description = "Certified builds of OpenJDK";
     longDescription = ''
diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
index b4338738f892..045aa4e5abae 100644
--- a/pkgs/development/compilers/zulu/default.nix
+++ b/pkgs/development/compilers/zulu/default.nix
@@ -111,6 +111,7 @@ in stdenv.mkDerivation {
 
   meta = with lib; {
     homepage = "https://www.azul.com/products/zulu/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode binaryNativeCode ];
     license = licenses.gpl2;
     description = "Certified builds of OpenJDK";
     longDescription = ''
