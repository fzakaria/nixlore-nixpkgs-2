From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pyjnius: disable on unsupported Python releases
Date: Wed, 17 May 2023 06:19:12 +0000
Message-ID: <232358.patch.d52c763b99ca@nixpkgs.nixlore.dev>
In-Reply-To: <232358@nixpkgs.nixlore.dev>
References: <232358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232358/commits/d52c763b99ca324c10c91d245b9b57a81d6d342b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/development/python-modules/pyjnius/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyjnius/default.nix b/pkgs/development/python-modules/pyjnius/default.nix
index 52915a7c4a95..292c5f1c116a 100644
--- a/pkgs/development/python-modules/pyjnius/default.nix
+++ b/pkgs/development/python-modules/pyjnius/default.nix
@@ -3,22 +3,21 @@
 , cython
 , fetchPypi
 , jdk
-, six
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyjnius";
   version = "1.5.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ZjRuJk8eIghrh8XINonqvP7xRQrGR2/YVr6kmLLhNz4=";
   };
 
-  propagatedBuildInputs = [
-    six
-  ];
-
   nativeBuildInputs = [
     jdk
     cython
