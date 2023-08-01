From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3.pkgs.correctionlib: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:33:37 +0000
Message-ID: <246529.patch.6edab97534c9@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/6edab97534c9b62a7af44fddaf8648e24c5c9366
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/correctionlib/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/correctionlib/default.nix b/pkgs/development/python-modules/correctionlib/default.nix
index 41ac4a8f8f36..865d57331118 100644
--- a/pkgs/development/python-modules/correctionlib/default.nix
+++ b/pkgs/development/python-modules/correctionlib/default.nix
@@ -6,6 +6,7 @@
 , scikit-build
 , setuptools
 , setuptools-scm
+, wheel
 , pybind11
 , pydantic
 , pytestCheckHook
@@ -24,6 +25,14 @@ buildPythonPackage rec {
     hash = "sha256-h3eggtPLSF/8ShQ5xzowZW1KSlcI/YBsPu3lsSyzHkw=";
   };
 
+  # 1. We use native cmake instead of the cmake module from PyPI.
+  # 2. We don't need make
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"cmake>=3.11.0",' "" \
+      --replace '"make"' ""
+  '';
+
   nativeBuildInputs = [
     cmake
     numpy
@@ -31,6 +40,7 @@ buildPythonPackage rec {
     setuptools
     setuptools-scm
     pybind11
+    wheel
   ];
 
   buildInputs = [
