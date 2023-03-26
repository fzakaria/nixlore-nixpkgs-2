From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.asyncpg: use pytestCheckHook
Date: Sun, 26 Mar 2023 20:27:54 +0000
Message-ID: <223296.patch.e4277a6cf1bd@nixpkgs.nixlore.dev>
In-Reply-To: <223296@nixpkgs.nixlore.dev>
References: <223296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223296/commits/e4277a6cf1bd8255fd3fb6f2898a4449061fd31c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncpg/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
index f996182f8479..d40ea0178cdc 100644
--- a/pkgs/development/python-modules/asyncpg/default.nix
+++ b/pkgs/development/python-modules/asyncpg/default.nix
@@ -4,6 +4,8 @@
 , uvloop
 , postgresql
 , pythonOlder
+, pytest-xdist
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -24,8 +26,14 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     uvloop
     postgresql
+    pytest-xdist
+    pytestCheckHook
   ];
 
+  preCheck = ''
+    rm -rf asyncpg/
+  '';
+
   pythonImportsCheck = [
     "asyncpg"
   ];
