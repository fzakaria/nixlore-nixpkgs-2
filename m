From: "Jan Pelle Thomson" <dev@skeleten.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gocd-agent, gocd-server: refactor
Date: Sat, 14 Aug 2021 07:51:52 +0000
Message-ID: <133901.patch.a4478b6109c8@nixpkgs.nixlore.dev>
In-Reply-To: <133901@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901/commits/a4478b6109c8506adbb4da90f4f5a6aa03681170
X-GitHub-Login: skeleten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements feedback given on the related PR:

 - Combine `version` and `rev`
 - Use `pname` rather than `name`
 - Use the proper hashes acquired by `nix-prefetch-url`
---
 .../gocd-agent/default.nix                    | 23 +++++++++++-------
 .../gocd-server/default.nix                   | 24 +++++++++++--------
 2 files changed, 28 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/gocd-agent/default.nix b/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
index 1b8b0fd7b195..b26d52adb7a2 100644
--- a/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchurl, unzip }:
 
 stdenv.mkDerivation rec {
-  name = "gocd-agent-${version}-${rev}";
-  version = "21.2.0";
-  rev = "12498";
+  pname = "gocd-agent";
+  version = "21.2.0-12498";
 
   src = fetchurl {
-    url = "https://download.go.cd/binaries/${version}-${rev}/generic/go-agent-${version}-${rev}.zip";
-    sha256 = "105e38058cb918bf0ff2c8a2458a911fddf2ff347d8e9ba7c9107972d58439f2";
+    url = "https://download.go.cd/binaries/${version}/generic/go-agent-${version}.zip";
+    sha256 = "1wirhkap4y8hr6krp3kx6kzz5p8zj654b8n8y87vy65rih2khphh";
   };
+
   meta = with lib; {
     description = "A continuous delivery server specializing in advanced workflow modeling and visualization";
     homepage = "http://www.go.cd";
@@ -19,8 +19,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ unzip ];
 
-  buildCommand = "
-    unzip $src -d $out
-    mv $out/go-agent-${version} $out/go-agent
-  ";
+  buildCommand =
+    let
+      versionParts = lib.splitString "-" version;
+      baseVersion = lib.lists.elemAt versionParts 0;
+    in
+    ''
+      unzip $src -d $out
+      mv $out/go-agent-${baseVersion} $out/go-agent
+    '';
 }
diff --git a/pkgs/development/tools/continuous-integration/gocd-server/default.nix b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
index c7a18519e20d..166e8d5597a7 100644
--- a/pkgs/development/tools/continuous-integration/gocd-server/default.nix
+++ b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
@@ -1,13 +1,12 @@
 { lib, stdenv, fetchurl, unzip }:
 
 stdenv.mkDerivation rec {
-  name = "gocd-server-${version}-${rev}";
-  version = "21.2.0";
-  rev = "12498";
+  pname = "gocd-server";
+  version = "21.2.0-12498";
 
   src = fetchurl {
-    url = "https://download.go.cd/binaries/${version}-${rev}/generic/go-server-${version}-${rev}.zip";
-    sha256 = "a465d23c55bd853636af6cff277b85665054fbd5864a8f13b48b2979f04ccac6";
+    url = "https://download.go.cd/binaries/${version}/generic/go-server-${version}.zip";
+    sha256 = "1ina9kq7jacbnh9qyjl6spxm8l36hmxjgzvcmwv3d1dxalyd4rd4";
   };
 
   meta = with lib; {
@@ -20,9 +19,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ unzip ];
 
-  buildCommand = "
-    unzip $src -d $out
-    mv $out/go-server-${version} $out/go-server
-    mkdir -p $out/go-server/conf
-  ";
+  buildCommand =
+    let
+      versionParts = lib.splitString "-" version;
+      baseVersion = lib.lists.elemAt versionParts 0;
+    in
+    ''
+      unzip $src -d $out
+      mv $out/go-server-${baseVersion} $out/go-server
+      mkdir -p $out/go-server/conf
+    '';
 }
