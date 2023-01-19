From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "python3Packages.py-sr25519-bindings: 0.1.5 -> 0.2.0"
Date: Thu, 19 Jan 2023 21:02:02 +0000
Message-ID: <211652.patch.165b0677e41b@nixpkgs.nixlore.dev>
In-Reply-To: <211652@nixpkgs.nixlore.dev>
References: <211652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211652/commits/165b0677e41b58c8896ad67d21dd7f5009d3e79c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1f1be99a018bbb0f5f46bd20b1a7092186426c59.
Cargo.lock should be updated at the same time as the package.
---
 .../python-modules/py-sr25519-bindings/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
index c2c8d961f6cc..9db6cc998956 100644
--- a/pkgs/development/python-modules/py-sr25519-bindings/default.nix
+++ b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "py-sr25519-bindings";
-  version = "0.2.0";
+  version = "0.1.5";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "polkascan";
     repo = "py-sr25519-bindings";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-Lu3J0+YeQHHKItOZTT24DlQAUJuE9fd+py6Eb46/MSE=";
+    rev = "a97398b386c10ebe0a1f6c45dea466add0d407ce";
+    sha256 = "sha256-RJfwWeD82J5QqY+qq2bC3vlqT75jUwhTXuIsza4qUzk=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
