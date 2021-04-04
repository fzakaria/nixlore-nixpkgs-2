From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.pandas: skip hanging/crashing test
Date: Sun, 04 Apr 2021 22:40:40 +0000
Message-ID: <118512.patch.b86327ef9320@nixpkgs.nixlore.dev>
In-Reply-To: <118512@nixpkgs.nixlore.dev>
References: <118512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118512/commits/b86327ef9320d385999b65a81ce7146f2aa3ce58
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 7fd551e192c9..df44b4998058 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -110,6 +110,13 @@ buildPythonPackage rec {
     "test_clipboard"
   ];
 
+  disabledTestPaths = [
+    # some test in this file either crashes python or hangs for hours
+    # TODO: figure out why and how to fix it
+    "tests/io/pytables/test_pytables_missing.py"
+    "tests/io/pytables/test_store.py"
+  ];
+
   # Tests have relative paths, and need to reference compiled C extensions
   # so change directory where `import .test` is able to be resolved
   preCheck = ''
