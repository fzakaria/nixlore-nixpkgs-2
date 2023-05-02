From: "MortenSlingsby" <morten.slingsby@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bytewax: 0.15.1 -> 0.16.0
Date: Tue, 02 May 2023 11:53:04 +0000
Message-ID: <229466.patch.b6b47d61cf03@nixpkgs.nixlore.dev>
In-Reply-To: <229466@nixpkgs.nixlore.dev>
References: <229466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229466/commits/b6b47d61cf031a5dfd67c1ef2e8117b34863c681
X-GitHub-Login: MortenSlingsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bytewax/default.nix        | 21 ++++++++++---------
 .../bytewax/remove-docs-test.patch            | 10 ++++-----
 2 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
index 36e85542c07d..e975dc32aee8 100644
--- a/pkgs/development/python-modules/bytewax/default.nix
+++ b/pkgs/development/python-modules/bytewax/default.nix
@@ -10,15 +10,14 @@
 , protobuf
 , cmake
 , gcc
-, dill
-, multiprocess
+, confluent-kafka
 , pytestCheckHook
 , pythonAtLeast
 }:
 
 buildPythonPackage rec {
   pname = "bytewax";
-  version = "0.15.1";
+  version = "0.16.0";
   format = "pyproject";
 
   disabled = pythonAtLeast "3.11";
@@ -27,7 +26,7 @@ buildPythonPackage rec {
     owner = "bytewax";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-4HZUu3WSrhxusvuVz8+8mndTu/9DML1tCH52eaWy+oE=";
+    hash = "sha256-XdFkFhN8Z15Zw5HZ2wmnNFoTzyRtIbB7TAtOpKwuKyY=";
   };
 
   # Remove docs tests, myst-docutils in nixpkgs is not compatible with package requirements.
@@ -36,7 +35,7 @@ buildPythonPackage rec {
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
-    hash = "sha256-IfVX3k9AsqP84aagCLSwxmutUoEkP8haD+t+VY4V02U=";
+    hash = "sha256-XGE1qPHi13/+8jjNCIgfzPudw561T0vUfJv5xnKySAg=";
   };
 
   nativeBuildInputs = [
@@ -54,12 +53,14 @@ buildPythonPackage rec {
     protobuf
   ];
 
-  propagatedBuildInputs = [
-    dill
-    multiprocess
-  ];
+  preCheck = ''
+    export PY_IGNORE_IMPORTMISMATCH=1
+  '';
 
-  checkInputs = [ pytestCheckHook ];
+  checkInputs = [
+    pytestCheckHook
+    confluent-kafka
+  ];
 
   meta = with lib; {
     description = "Python Stream Processing";
diff --git a/pkgs/development/python-modules/bytewax/remove-docs-test.patch b/pkgs/development/python-modules/bytewax/remove-docs-test.patch
index 28e7848cea28..d5c9269a01b2 100644
--- a/pkgs/development/python-modules/bytewax/remove-docs-test.patch
+++ b/pkgs/development/python-modules/bytewax/remove-docs-test.patch
@@ -1,10 +1,10 @@
 diff --git a/pyproject.toml b/pyproject.toml
-index 9b6ee4b..4a82c15 100644
+index 41b5c90..e7c7b2d 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -56,5 +56,4 @@ testpaths = [
- 
-     # TODO: Turn back on markdown tests once we stabilize inputs.
- 
+@@ -50,6 +50,5 @@ doctest_optionflags = "NORMALIZE_WHITESPACE"
+ testpaths = [
+     "pytests",
+     "pysrc",
 -    "docs",
  ]
