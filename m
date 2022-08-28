From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.bcrypt: 3.2.2 -> 4.0.0
Date: Sun, 28 Aug 2022 20:24:00 +0000
Message-ID: <188700.patch.048fc400f552@nixpkgs.nixlore.dev>
In-Reply-To: <188700@nixpkgs.nixlore.dev>
References: <188700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188700/commits/048fc400f552b597279f6d470d8e423fb242c6af
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bcrypt/default.nix         | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index 592b5b22d47d..708475298dea 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -1,37 +1,44 @@
 { lib
 , buildPythonPackage
-, setuptools
-, isPyPy
 , fetchPypi
+, libiconv
 , pythonOlder
-, cffi
 , pytestCheckHook
-, six
+, rustPlatform
+, setuptools-rust
 }:
 
 buildPythonPackage rec {
   pname = "bcrypt";
-  version = "3.2.2";
+  version = "4.0.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-QzxBDCF3BXcF2iqfLNAd0VdJOyp6wUyFk6FrPatra/s=";
+    sha256 = "sha256-xZwXD8kiX6rQTd4bph2FtBOUbozi5fX1/zDf1nKD8xk=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-  ];
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    name = "${pname}-${version}";
+    inherit src;
+    sourceRoot = "${pname}-${version}/${cargoRoot}";
+    sha256 = "sha256-HvfRLyUhlXVuvxWrtSDKx3rMKJbjvuiMcDY6g+pYFS0=";
+  };
 
-  propagatedBuildInputs = [
-    six
-    cffi
-  ];
+  cargoRoot = "src/_bcrypt";
 
-  propagatedNativeBuildInputs = [
-    cffi
+  nativeBuildInputs = [
+    setuptools-rust
+  ] ++ (with rustPlatform; [
+    cargoSetupHook
+    rust.cargo
+    rust.rustc
+  ]);
+
+  buildInputs = [
+    libiconv
   ];
 
   checkInputs = [
