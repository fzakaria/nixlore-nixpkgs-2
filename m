From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-7_0: 7.0.48 -> 7.0.50
Date: Sat, 12 Dec 2026 20:44:38 +0000
Message-ID: <601533.patch.bc2d75c76ebf@nixpkgs.nixlore.dev>
In-Reply-To: <601533@nixpkgs.nixlore.dev>
References: <601533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601533/commits/bc2d75c76ebf47be759690de94a8cfaa43b6860c
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212204438.AaTLKEciQ87FlNu8YhlhPiiA_RBMYVCEHlmBq57t0i4@z>

https://www.mongodb.com/docs/manual/release-notes/7.0-changelog/#7050-changelog

Fixes: CVE-2026-141604
Fixes: CVE-2026-141609
Fixes: CVE-2026-141613
Fixes: CVE-2026-141615
Fixes: CVE-2026-141616
Fixes: CVE-2026-141617
Fixes: CVE-2026-141618
Fixes: CVE-2026-141620
Fixes: CVE-2026-141621
Fixes: CVE-2026-141622
Fixes: CVE-2026-141625
Fixes: CVE-2026-141626
Fixes: CVE-2026-141628
Fixes: CVE-2026-141629
Fixes: CVE-2026-141630
Fixes: CVE-2026-141631
Fixes: CVE-2026-141633
Fixes: CVE-2026-141636
Fixes: CVE-2026-141637
Fixes: CVE-2026-141638
Fixes: CVE-2026-147581
Fixes: CVE-2026-147582
---
 pkgs/servers/nosql/mongodb/7.0.nix            |  7 ++----
 .../nosql/mongodb/mongodb-python312.patch     | 22 -------------------
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/servers/nosql/mongodb/mongodb-python312.patch

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index 62c534b52e4f7..3dd9b80c58c39 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -21,17 +21,14 @@ let
 in
 buildMongoDB {
   inherit avxSupport;
-  version = "7.0.48";
-  hash = "sha256-2+MDQxXBR+yj89TCH9vX8WXpIWzHye9QhLGsdVXdUbo=";
+  version = "7.0.50";
+  hash = "sha256-yM4RU6Ylbh5US0T6YLrx8KOZI7KL74sBN8m9Wtr7low=";
   patches = [
     # ModuleNotFoundError: No module named 'mongo_tooling_metrics':
     # NameError: name 'SConsToolingMetrics' is not defined:
     # The recommended linker 'lld' is not supported with the current compiler configuration, you can try the 'gold' linker with '--linker=gold'.
     ./mongodb7-SConstruct.patch
 
-    # Fix building with python 3.12 since the imp module was removed
-    ./mongodb-python312.patch
-
     # mongodb-7_0's mozjs uses avx2 instructions
     # https://github.com/GermanAizek/mongodb-without-avx/issues/16
   ]
diff --git a/pkgs/servers/nosql/mongodb/mongodb-python312.patch b/pkgs/servers/nosql/mongodb/mongodb-python312.patch
deleted file mode 100644
index c0fa630dddca4..0000000000000
--- a/pkgs/servers/nosql/mongodb/mongodb-python312.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/buildscripts/moduleconfig.py b/buildscripts/moduleconfig.py
-index b4d0bba0490..f59ddd7bc5c 100644
---- a/buildscripts/moduleconfig.py
-+++ b/buildscripts/moduleconfig.py
-@@ -27,7 +27,7 @@ MongoDB SConscript files do.
- __all__ = ('discover_modules', 'discover_module_directories', 'configure_modules',
-            'register_module_test')  # pylint: disable=undefined-all-variable
- 
--import imp
-+import importlib
- import inspect
- import os
- 
-@@ -71,7 +71,7 @@ def discover_modules(module_root, allowed_modules):
-             print("adding module: %s" % (name))
-             fp = open(build_py, "r")
-             try:
--                module = imp.load_module("module_" + name, fp, build_py,
-+                module = importlib.load_module("module_" + name, fp, build_py,
-                                          (".py", "r", imp.PY_SOURCE))
-                 if getattr(module, "name", None) is None:
-                     module.name = name
