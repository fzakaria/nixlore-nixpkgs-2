From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch-bin: add patch for CVE-2022-45907
Date: Sat, 24 Dec 2022 23:01:49 +0000
Message-ID: <207621.patch.fdf125db2a6d@nixpkgs.nixlore.dev>
In-Reply-To: <207621@nixpkgs.nixlore.dev>
References: <207621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207621/commits/fdf125db2a6de93d4f5b207d77b89b1cb09d2ceb
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use a technique previously used in release-22.05's streamlit
package (see 8b839e5760968a40945a90697e8b0480301c4aef) to
"patch" source in a wheel.
---
 pkgs/development/python-modules/torch/bin.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
index ac83f1015726..f683d69f644a 100644
--- a/pkgs/development/python-modules/torch/bin.nix
+++ b/pkgs/development/python-modules/torch/bin.nix
@@ -1,6 +1,7 @@
 { lib, stdenv
 , buildPythonPackage
 , fetchurl
+, fetchpatch
 , isPy37
 , isPy38
 , isPy39
@@ -14,6 +15,8 @@
 , requests
 , setuptools
 , typing-extensions
+, unzip
+, zip
 }:
 
 let
@@ -33,9 +36,42 @@ in buildPythonPackage {
 
   src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-45907.patch";
+      url = "https://github.com/pytorch/pytorch/commit/74a9ca993bd79f8131829e9c946657fa9a1d05ef.patch";
+      # luckily the fix itself is confined to a single
+      # python file provided as source in the wheel, so
+      # we can patch it despite this nominally being a
+      # binary package
+      includes = [ "torch/jit/annotations.py" ];
+      sha256 = "sha256-KpLeuyF06hSeFeTncoYStIWsB8qv1b1X/ntPR59Xr1g=";
+    })
+  ];
+  # extract wheel, run normal patch phase, repack wheel.
+  # effectively a "wheelPatchPhase". not a normal thing
+  # to do but needs must.
+  patchPhase = ''
+    wheelFile="$(realpath -s dist/*.whl)"
+    pushd "$(mktemp -d)"
+
+    unzip -q "$wheelFile"
+
+    patchPhase
+
+    newZip="$(mktemp -d)"/new.zip
+    zip -rq "$newZip" *
+    rm -rf "$wheelFile"
+    cp "$newZip" "$wheelFile"
+
+    popd
+  '';
+
   nativeBuildInputs = [
     addOpenGLRunpath
     patchelf
+    unzip
+    zip
   ];
 
   propagatedBuildInputs = [
