From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2/OVMF: add hooks for building for IA32 on 64bit stdenv
Date: Sat, 10 Apr 2021 09:01:01 +0000
Message-ID: <118991.patch.cf0f61d43c96@nixpkgs.nixlore.dev>
In-Reply-To: <118991@nixpkgs.nixlore.dev>
References: <118991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118991/commits/cf0f61d43c961377efd27af9aa15cb6c074a86c2
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, building for IA32 via pkgsi686Linux stdenv is broken.
This nominally fixes #118985 by allowing you to specify crossIa32, which
overrides targetArch, projectDscPath, buildType.

`nix-build -E 'with import <nixpkgs> {}; pkgs.OVMF.override { crossIa32 = true; }'`

This also moves all the logic for targetArch, projectDscPath, and builtType
into OVMF since that is not used within edk2/default.nix itself
---
 .../virtualization/OVMF/default.nix           | 26 +++++++++++++++++--
 pkgs/development/compilers/edk2/default.nix   | 16 +-----------
 2 files changed, 25 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index aed59e05a980..e5eb4811a303 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -2,25 +2,47 @@
 , csmSupport ? false, seabios ? null
 , secureBoot ? false
 , httpSupport ? false
+, crossIa32 ? false
 }:
 
 assert csmSupport -> seabios != null;
+assert crossIa32 == false || (stdenv.isi686 || stdenv.isx86_64);
 
 let
 
   projectDscPath = if stdenv.isi686 then
     "OvmfPkg/OvmfPkgIa32.dsc"
   else if stdenv.isx86_64 then
-    "OvmfPkg/OvmfPkgX64.dsc"
+    if crossIa32 then
+      "OvmfPkg/OvmfPkgIa32.dsc"
+    else
+      "OvmfPkg/OvmfPkgX64.dsc"
   else if stdenv.isAarch64 then
     "ArmVirtPkg/ArmVirtQemu.dsc"
   else
     throw "Unsupported architecture";
 
+  buildType = if stdenv.isDarwin then
+    "CLANGPDB"
+  else
+    "GCC5";
+
+  targetArch = if stdenv.isi686 then
+    "IA32"
+  else if stdenv.isx86_64 then
+    if crossIa32 then
+      "IA32"
+    else
+      "X64"
+  else if stdenv.isAarch64 then
+    "AARCH64"
+  else
+    throw "Unsupported architecture";
+
   version = lib.getVersion edk2;
 in
 
-edk2.mkDerivation projectDscPath {
+edk2.mkDerivation projectDscPath targetArch buildType {
   name = "OVMF-${version}";
 
   outputs = [ "out" "fd" ];
diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 51e0842d4beb..e0518c5ba6e5 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -16,25 +16,11 @@
 let
   pythonEnv = python3.withPackages (ps: [ps.tkinter]);
 
-targetArch = if stdenv.isi686 then
-  "IA32"
-else if stdenv.isx86_64 then
-  "X64"
-else if stdenv.isAarch64 then
-  "AARCH64"
-else
-  throw "Unsupported architecture";
-
 buildStdenv = if stdenv.isDarwin then
   overrideCC clangStdenv [ clang_9 llvmPackages_9.llvm llvmPackages_9.lld ]
 else
   stdenv;
 
-buildType = if stdenv.isDarwin then
-    "CLANGPDB"
-  else
-    "GCC5";
-
 edk2 = buildStdenv.mkDerivation {
   pname = "edk2";
   version = "202011";
@@ -71,7 +57,7 @@ edk2 = buildStdenv.mkDerivation {
   };
 
   passthru = {
-    mkDerivation = projectDscPath: attrs: buildStdenv.mkDerivation ({
+    mkDerivation = projectDscPath: targetArch: buildType: attrs: buildStdenv.mkDerivation ({
       inherit (edk2) src;
 
       buildInputs = [ bc pythonEnv ] ++ attrs.buildInputs or [];
