From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyproj: add pythonImportsCheck
Date: Tue, 28 Mar 2023 20:15:55 +0000
Message-ID: <223627.patch.3c836d58d128@nixpkgs.nixlore.dev>
In-Reply-To: <223627@nixpkgs.nixlore.dev>
References: <223627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223627/commits/3c836d58d1286fe62e733d1128011b865b128b46
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyproj/default.nix            | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index 3ad88bc54937..f3ff10b3c16b 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -84,6 +84,22 @@ buildPythonPackage rec {
     "test_transformer_group__download_grids"
   ];
 
+  pythonImportsCheck = [
+    "pyproj"
+    "pyproj.crs"
+    "pyproj.transformer"
+    "pyproj.geod"
+    "pyproj.proj"
+    "pyproj.database"
+    "pyproj.list"
+    "pyproj.datadir"
+    "pyproj.network"
+    "pyproj.sync"
+    "pyproj.enums"
+    "pyproj.aoi"
+    "pyproj.exceptions"
+  ];
+
   meta = {
     description = "Python interface to PROJ library";
     homepage = "https://github.com/pyproj4/pyproj";
