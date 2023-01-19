From: "Thiago Franco de Moraes" <totonixsame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fastparquet: 0.8.1 -> 2022.12.0
Date: Thu, 19 Jan 2023 15:45:55 +0000
Message-ID: <211599.patch.a821abf92424@nixpkgs.nixlore.dev>
In-Reply-To: <211599@nixpkgs.nixlore.dev>
References: <211599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211599/commits/a821abf92424822eee900c80c535f3e0ea5693ea
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastparquet/default.nix        | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
index e11aac39f7e6..01523a1c98ec 100644
--- a/pkgs/development/python-modules/fastparquet/default.nix
+++ b/pkgs/development/python-modules/fastparquet/default.nix
@@ -2,12 +2,15 @@
 , buildPythonPackage
 , fetchFromGitHub
 , python
+, cython
 , numba
 , numpy
 , pandas
 , cramjam
 , fsspec
+, git
 , thrift
+, setuptools-scm
 , python-lzo
 , pytestCheckHook
 , pythonOlder
@@ -15,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "fastparquet";
-  version = "0.8.1";
+  version = "2022.12.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +27,7 @@ buildPythonPackage rec {
     owner = "dask";
     repo = pname;
     rev = version;
-    hash = "sha256-rWrbHHcJMahaUV8+YuKkZUhdboNFUK9btjvdg74lCxc=";
+    hash = "sha256-/DSe2vZwrHHTuAXWJh9M1wCes5c4/QAVUnJVEI4Evyw=";
   };
 
   propagatedBuildInputs = [
@@ -36,6 +39,14 @@ buildPythonPackage rec {
     thrift
   ];
 
+  SETUPTOOLS_SCM_PRETEND_VERSION="${version}";
+
+  nativeBuildInputs = [
+    git
+    cython
+    setuptools-scm
+  ];
+
   passthru.optional-dependencies = {
     lzo = [
       python-lzo
