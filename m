From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python310Packages.poetry-dynamic-versioning: disable tests
Date: Thu, 11 Nov 2021 18:51:43 +0000
Message-ID: <145528.patch.5c9cdef573ec@nixpkgs.nixlore.dev>
In-Reply-To: <145528@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528/commits/5c9cdef573ecca8a6b66d81451153e60c3022e45
X-GitHub-Login: jonringer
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
index 00baeef1185b..78aeef5a4826 100644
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
