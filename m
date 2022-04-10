From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.duckdb: skip mypy stub tests
Date: Sun, 10 Apr 2022 18:09:07 +0000
Message-ID: <168162.patch.2ff0fe957185@nixpkgs.nixlore.dev>
In-Reply-To: <168162@nixpkgs.nixlore.dev>
References: <168162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168162/commits/2ff0fe95718587916dd8053bd2696337c3d51734
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duckdb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 787a54f26769..eb6b589ec750 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -32,6 +32,10 @@ buildPythonPackage rec {
     mypy
     pytestCheckHook
   ];
+  disabledTestPaths = [
+    # stub tests have been "nuked" upstream anyway as they are too troublesome
+    "tests/stubs/test_stubs.py"
+  ];
 
   pythonImportsCheck = [
     "duckdb"
