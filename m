From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.keyring: always use importlib-metadata
Date: Sun, 18 Apr 2021 18:03:21 +0000
Message-ID: <119819.patch.050a6cf83d89@nixpkgs.nixlore.dev>
In-Reply-To: <119819@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819/commits/050a6cf83d89a7b5e6209b961c960346921bbe17
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keyring/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index e7340561cdc5..79283ff6e774 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPythonPackage, fetchPypi, pythonOlder
+{ lib, stdenv, buildPythonPackage, fetchPypi, pythonOlder, fetchpatch
 , setuptools-scm
 , importlib-metadata
 , dbus-python
@@ -25,15 +25,16 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
-    importlib-metadata
-  ] ++ lib.optionals stdenv.isLinux [
+  propagatedBuildInputs = [
+    # this should be optional, however, it has a different API
+    importlib-metadata # see https://github.com/jaraco/keyring/issues/503#issuecomment-798973205
+
     dbus-python
     jeepney
     secretstorage
   ];
 
-  pythonImportsCheck = [ "keyring" ];
+  pythonImportsCheck = [ "keyring" "keyring.backend" ];
 
   meta = with lib; {
     description = "Store and access your passwords safely";
