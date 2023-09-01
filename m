From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.argon2-cffi-bindings: use system libargon2
Date: Fri, 01 Sep 2023 19:30:05 +0000
Message-ID: <252834.patch.b55e27cc5c8f@nixpkgs.nixlore.dev>
In-Reply-To: <252834@nixpkgs.nixlore.dev>
References: <252834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252834/commits/b55e27cc5c8f71e6f80a8011b36c8383a2087eca
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argon2-cffi-bindings uses a vendored copy of libargon2 by default, but can
be configured to use a system installation. This reduces the output size
avoids issues with the build system mistakenly trying to use SSE2 on
non-x86 platforms when cross-compiling.
---
 .../python-modules/argon2-cffi-bindings/default.nix          | 5 +++++
 pkgs/development/python-modules/argon2-cffi/default.nix      | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
index 1dc4337e26e68..77182cbd6a436 100644
--- a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, libargon2
 , cffi
 , setuptools-scm
 }:
@@ -14,6 +15,8 @@ buildPythonPackage rec {
     sha256 = "bb89ceffa6c791807d1305ceb77dbfacc5aa499891d2c55661c6459651fc39e3";
   };
 
+  buildInputs = [ libargon2 ];
+
   nativeBuildInputs = [
     setuptools-scm
     cffi
@@ -23,6 +26,8 @@ buildPythonPackage rec {
     cffi
   ];
 
+  env.ARGON2_CFFI_USE_SYSTEM = 1;
+
   # tarball doesn't include tests, but the upstream tests are minimal
   doCheck = false;
   pythonImportsCheck = [ "_argon2_cffi_bindings" ];
diff --git a/pkgs/development/python-modules/argon2-cffi/default.nix b/pkgs/development/python-modules/argon2-cffi/default.nix
index 0521efc444cdf..9d59b5fbad659 100644
--- a/pkgs/development/python-modules/argon2-cffi/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ six argon2-cffi-bindings ]
     ++ lib.optional (!isPy3k) enum34;
 
-  ARGON2_CFFI_USE_SSE2 = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) "0";
-
   nativeCheckInputs = [ hypothesis pytest wheel ];
   checkPhase = ''
     pytest tests
