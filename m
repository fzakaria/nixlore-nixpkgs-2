From: "Alex Konradi" <alexkonradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move cffi to propagatedNativeBuildInputs
Date: Tue, 12 Sep 2023 03:27:45 +0000
Message-ID: <254657.patch.8b9b463597a6@nixpkgs.nixlore.dev>
In-Reply-To: <254657@nixpkgs.nixlore.dev>
References: <254657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254657/commits/8b9b463597a64c416a3467e6aceea8a6e92b5c85
X-GitHub-Login: akonradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the approach of #135447 and move the cffi package from
propagatedBuildInputs to propagatedNativeBuildInputs. Also disable
passing the -msse2 flag to the compiler when cross-compiling. This is a
conservative approach that mirrors that in the argon2-cffi package.
---
 .../python-modules/argon2-cffi-bindings/default.nix          | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
index 3f1f3f86666c..b8069e020edb 100644
--- a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , cffi
 , setuptools-scm
+, stdenv
 }:
 
 buildPythonPackage rec {
@@ -18,10 +19,12 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  propagatedNativeBuildInputs = [
     cffi
   ];
 
+  ARGON2_CFFI_USE_SSE2 = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) "0";
+
   # tarball doesn't include tests, but the upstream tests are minimal
   doCheck = false;
   pythonImportsCheck = [ "_argon2_cffi_bindings" ];
