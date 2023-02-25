From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.nocaselist: 1.0.6 -> 1.1.0
Date: Sat, 25 Feb 2023 17:11:57 +0000
Message-ID: <218287.patch.a9b78b18a567@nixpkgs.nixlore.dev>
In-Reply-To: <218287@nixpkgs.nixlore.dev>
References: <218287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218287/commits/a9b78b18a567d6ffe578d0dd3d3bd78ba5e19148
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pywbem/nocaselist/blob/1.1.0/docs/changes.rst
---
 pkgs/development/python-modules/nocaselist/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nocaselist/default.nix b/pkgs/development/python-modules/nocaselist/default.nix
index 900308eb185b..a1c8909e5fa4 100644
--- a/pkgs/development/python-modules/nocaselist/default.nix
+++ b/pkgs/development/python-modules/nocaselist/default.nix
@@ -3,20 +3,25 @@
 , fetchPypi
 , pytestCheckHook
 , pythonOlder
+, six
 }:
 
 buildPythonPackage rec {
   pname = "nocaselist";
-  version = "1.0.6";
+  version = "1.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-SPBn+MuEEkXzTQMSC8G6mQDxOxnLUbzGx77gF/fIdNo=";
+    sha256 = "sha256-qZOEq8cAxAnp3vcUN2PhjfrTMv3/fjD64fbRows3J3I=";
   };
 
+  propagatedBuildInputs = [
+    six
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
