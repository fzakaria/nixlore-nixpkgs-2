From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scancode-toolkit: fix build
Date: Sat, 20 May 2023 18:55:44 +0000
Message-ID: <233068.patch.384aff71f2d2@nixpkgs.nixlore.dev>
In-Reply-To: <233068@nixpkgs.nixlore.dev>
References: <233068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233068/commits/384aff71f2d2bdd044e3c7072b4bdfc431eeac62
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 31.2.4 requires an alpha release of spdx-tools, but we package a
stable release. A patch is necessary to use the stable API.
---
 .../python-modules/scancode-toolkit/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index 9d50a87e3c48..4dc74dcbf6a1 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -16,9 +16,10 @@
 , extractcode-libarchive
 , fasteners
 , fetchPypi
+, fetchpatch
 , fingerprints
 , ftfy
-, gemfileparser
+, gemfileparser2
 , html5lib
 , importlib-metadata
 , intbitset
@@ -89,7 +90,7 @@ buildPythonPackage rec {
     fasteners
     fingerprints
     ftfy
-    gemfileparser
+    gemfileparser2
     html5lib
     importlib-metadata
     intbitset
@@ -133,13 +134,23 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "${pname}-allow-stable-spdx-tools.patch";
+      url = "https://github.com/nexB/scancode-toolkit/commit/d89ab6584d3df6b7eb1d1394559e9d967d6db6ae.patch";
+      includes = [ "src/*" ];
+      hash = "sha256-AU3vJlOxmCy3yvkupVaAVxAKxJI3ymXEk+A5DWSkfOM=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "pdfminer.six >= 20200101" "pdfminer.six" \
       --replace "pluggy >= 0.12.0, < 1.0" "pluggy" \
       --replace "pygmars >= 0.7.0" "pygmars" \
       --replace "license_expression >= 21.6.14" "license_expression" \
-      --replace "intbitset >= 2.3.0,  < 3.0" "intbitset"
+      --replace "intbitset >= 2.3.0,  < 3.0" "intbitset" \
+      --replace "spdx_tools == 0.7.0a3" "spdx_tools"
   '';
 
   # Importing scancode needs a writeable home, and preCheck happens in between
