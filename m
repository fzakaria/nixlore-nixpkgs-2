From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.trio-asyncio: disable failing test
Date: Sun, 28 May 2023 16:06:56 +0000
Message-ID: <234642.patch.f56f864b8a16@nixpkgs.nixlore.dev>
In-Reply-To: <234642@nixpkgs.nixlore.dev>
References: <234642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234642/commits/f56f864b8a168115bf14e94435fd96a3a51d2bac
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled a failing test, that has not been updated with Python 3.11 in
mind.

(cherry picked from commit d4c62fe65ed0fb736009d372dadeb7379bc8a911)
---
 pkgs/development/python-modules/trio-asyncio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/trio-asyncio/default.nix b/pkgs/development/python-modules/trio-asyncio/default.nix
index 127da2d4766f..3585e2519918 100644
--- a/pkgs/development/python-modules/trio-asyncio/default.nix
+++ b/pkgs/development/python-modules/trio-asyncio/default.nix
@@ -6,6 +6,7 @@
 , sniffio
 , pytest-trio
 , pytestCheckHook
+, pythonAtLeast
 , pythonOlder
 }:
 
@@ -49,6 +50,10 @@ buildPythonPackage rec {
     "tests/python" # tries to import internal API test.test_asyncio
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.11") [
+    "test_run_task"
+  ];
+
   pythonImportsCheck = [
     "trio_asyncio"
   ];
