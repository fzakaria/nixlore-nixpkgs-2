From: "nialov" <nikolasovaskainen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygeos: fix version 0.14 build
Date: Tue, 17 Jan 2023 10:31:24 +0000
Message-ID: <211217.patch.49daadf0235e@nixpkgs.nixlore.dev>
In-Reply-To: <211217@nixpkgs.nixlore.dev>
References: <211217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211217/commits/49daadf0235eca9a0f0c057c0e582b5e22a5206e
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygeos/default.nix         |  6 ----
 .../pygeos/fix-for-geos-3-11.patch            | 29 -------------------
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pygeos/fix-for-geos-3-11.patch

diff --git a/pkgs/development/python-modules/pygeos/default.nix b/pkgs/development/python-modules/pygeos/default.nix
index c6ce198ee26d..f905cc62eb79 100644
--- a/pkgs/development/python-modules/pygeos/default.nix
+++ b/pkgs/development/python-modules/pygeos/default.nix
@@ -17,12 +17,6 @@ buildPythonPackage rec {
     sha256 = "sha256-MPvBf2SEQgC4UTO4hfz7ZVQbh3lTH270+P5GfT+6diM=";
   };
 
-  patches = [
-    # Adapt https://github.com/shapely/shapely/commit/4889bd2d72ff500e51ba70d5b954241878349562,
-    # backporting to pygeos
-    ./fix-for-geos-3-11.patch
-  ];
-
   nativeBuildInputs = [
     geos # for geos-config
     cython
diff --git a/pkgs/development/python-modules/pygeos/fix-for-geos-3-11.patch b/pkgs/development/python-modules/pygeos/fix-for-geos-3-11.patch
deleted file mode 100644
index fe81c0769c18..000000000000
--- a/pkgs/development/python-modules/pygeos/fix-for-geos-3-11.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From ea82dbefeb573150935eb78a6916813775512e76 Mon Sep 17 00:00:00 2001
-From: Joris Van den Bossche <jorisvandenbossche@gmail.com>
-Date: Tue, 26 Apr 2022 22:17:00 +0200
-Subject: [PATCH] TST: fix tests for GEOS main (#1357) (backported for nixpkgs)
-
----
- pygeos/tests/test_constructive.py | 6 +++++-
- 1 file changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/pygeos/tests/test_constructive.py b/pygeos/tests/test_constructive.py
-index 87c0a9f..b3459d1 100644
---- a/pygeos/tests/test_constructive.py
-+++ b/pygeos/tests/test_constructive.py
-@@ -48,7 +48,11 @@ def test_no_args_array(geometry, func):
- @pytest.mark.parametrize("geometry", all_types)
- @pytest.mark.parametrize("func", CONSTRUCTIVE_FLOAT_ARG)
- def test_float_arg_array(geometry, func):
--    if func is pygeos.offset_curve and pygeos.get_type_id(geometry) not in [1, 2]:
-+    if (
-+        func is pygeos.offset_curve
-+        and pygeos.get_type_id(geometry) not in [1, 2]
-+        and pygeos.geos_version < (3, 11, 0)
-+    ):
-         with pytest.raises(GEOSException, match="only accept linestrings"):
-             func([geometry, geometry], 0.0)
-         return
--- 
-2.36.1
-
