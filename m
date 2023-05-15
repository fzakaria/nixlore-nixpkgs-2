From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ansible-lint: 6.15.0 -> 6.16.0
Date: Mon, 15 May 2023 23:22:09 +0000
Message-ID: <232115.patch.b0a4b5849510@nixpkgs.nixlore.dev>
In-Reply-To: <232115@nixpkgs.nixlore.dev>
References: <232115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232115/commits/b0a4b5849510b77d90a3213720ff0cc5798be939
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ansible/ansible-lint/releases/tag/v6.16.0
---
 .../python-modules/ansible-lint/default.nix   | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index 0307a8854557..f50b333065f6 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -1,35 +1,36 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , setuptools-scm
-, ansible-compat
 , ansible-core
 , black
-, enrich
 , filelock
 , flaky
 , jsonschema
+, packaging
 , pythonOlder
-, pytest
 , pytest-xdist
 , pytestCheckHook
+, pythonRelaxDepsHook
 , pyyaml
 , rich
 , ruamel-yaml
+, subprocess-tee
 , wcmatch
 , yamllint
 }:
 
 buildPythonPackage rec {
   pname = "ansible-lint";
-  version = "6.15.0";
+  version = "6.16.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TOeQzwAGdgugHYuUbYAwNwL8dFS9GcazB53ZjUBRfm8=";
+    hash = "sha256-34Lzk18SCeMHRAjurl6DfM7G/VLB0xJmif9BJKuwpcs=";
   };
 
   postPatch = ''
@@ -39,20 +40,26 @@ buildPythonPackage rec {
   '';
 
   nativeBuildInputs = [
+    setuptools
     setuptools-scm
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "ruamel.yaml"
   ];
 
   propagatedBuildInputs = [
-    ansible-compat
+    # https://github.com/ansible/ansible-lint/blob/master/.config/requirements.in
     ansible-core
     black
-    enrich
     filelock
     jsonschema
-    pytest # yes, this is an actual runtime dependency
+    packaging
     pyyaml
     rich
     ruamel-yaml
+    subprocess-tee
     wcmatch
     yamllint
   ];
