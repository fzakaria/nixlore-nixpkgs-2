From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.argon2-cffi: use pytestCheckHook
Date: Fri, 01 Sep 2023 19:30:08 +0000
Message-ID: <252834.patch.adf495d55f13@nixpkgs.nixlore.dev>
In-Reply-To: <252834@nixpkgs.nixlore.dev>
References: <252834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252834/commits/adf495d55f131c11ae0c31a52154138836332258
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/argon2-cffi/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/argon2-cffi/default.nix b/pkgs/development/python-modules/argon2-cffi/default.nix
index 7b7446641b4b5..da9022c93f192 100644
--- a/pkgs/development/python-modules/argon2-cffi/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi/default.nix
@@ -1,5 +1,5 @@
 { hypothesis
-, pytest
+, pytestCheckHook
 , buildPythonPackage
 , fetchPypi
 , lib
@@ -24,10 +24,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ argon2-cffi-bindings ];
 
-  nativeCheckInputs = [ hypothesis pytest ];
-  checkPhase = ''
-    pytest tests
-  '';
+  nativeCheckInputs = [ hypothesis pytestCheckHook ];
 
   pythonImportsCheck = [ "argon2" ];
 
