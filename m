From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.keyring: fix build
Date: Mon, 12 Apr 2021 18:28:31 +0000
Message-ID: <119253.patch.29696c3dbdbd@nixpkgs.nixlore.dev>
In-Reply-To: <119253@nixpkgs.nixlore.dev>
References: <119253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119253/commits/29696c3dbdbd02ff5f903929ae0b7a496fa35e18
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keyring/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index df538a40c958..ed224ec09038 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPythonPackage, fetchPypi, isPy27, pythonOlder
+{ lib, stdenv, buildPythonPackage, fetchPypi, isPy27
 , dbus-python
 , entrypoints
 , importlib-metadata
@@ -26,9 +26,8 @@ buildPythonPackage rec {
 
   checkInputs = [ pytest pytest-flake8 ];
 
-  propagatedBuildInputs = [ dbus-python entrypoints ]
-  ++ lib.optional stdenv.isLinux secretstorage
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  propagatedBuildInputs = [ dbus-python entrypoints importlib-metadata ]
+  ++ lib.optional stdenv.isLinux secretstorage;
 
   # checks try to access a darwin path on linux
   doCheck = false;
