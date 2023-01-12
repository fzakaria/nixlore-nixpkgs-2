From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python310Packages.poetry-dynamic-versioning: disable tests
Date: Thu, 12 Jan 2023 17:07:25 +0000
Message-ID: <210389.patch.7d24dc44d675@nixpkgs.nixlore.dev>
In-Reply-To: <210389@nixpkgs.nixlore.dev>
References: <210389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210389/commits/7d24dc44d67541d50862026ab26231b1e3563e50
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 E           RuntimeError: The command 'poetry build' returned code 2. Output:
 E           Creating virtualenv poetry-dynamic-versioning-nj6DJBl3-py3.10 in /homeless-shelter/.cache/pypoetry/virtualenvs
 E           usage: virtualenv ...
 E           virtualenv: error: argument dest: the destination . is not write-able at /
 tests/test_integration.py:43: RuntimeError
---
 .../python-modules/poetry-dynamic-versioning/default.nix     | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
index e42228eb3b4e..ff84a98353af 100644
--- a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
@@ -5,6 +5,7 @@
 , jinja2
 , markupsafe
 , poetry-core
+, poetry
 , pytestCheckHook
 , pythonOlder
 , tomlkit
@@ -37,8 +38,12 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
+    poetry
   ];
 
+  # virtualenv: error: argument dest: the destination . is not write-able at /
+  doCheck = false;
+
   disabledTests = [
     # these require .git, but leaveDotGit = true doesn't help
     "test__get_version__defaults"
