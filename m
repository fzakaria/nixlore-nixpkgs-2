From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3.pkgs.fastparquet: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:33:53 +0000
Message-ID: <246529.patch.8be368f85afa@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/8be368f85afaf8e1cea420aa543257f4adfc176d
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fastparquet/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
index 8b421b1716bc..dcb48ced65a5 100644
--- a/pkgs/development/python-modules/fastparquet/default.nix
+++ b/pkgs/development/python-modules/fastparquet/default.nix
@@ -4,7 +4,9 @@
 , python
 , cython
 , setuptools
+, setuptools-scm
 , substituteAll
+, wheel
 , numpy
 , pandas
 , cramjam
@@ -30,9 +32,13 @@ buildPythonPackage rec {
     hash = "sha256-1hWiwXjTgflQlmy0Dk2phUa1cgYBvvH99tb0TdUmDRI=";
   };
 
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   nativeBuildInputs = [
     cython
     setuptools
+    setuptools-scm
+    wheel
   ];
 
   patches = [
@@ -43,6 +49,10 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"pytest-runner"' "" \
+      --replace "oldest-supported-numpy" "numpy"
+
     substituteInPlace setup.py \
       --replace "'pytest-runner'," "" \
       --replace "oldest-supported-numpy" "numpy"
