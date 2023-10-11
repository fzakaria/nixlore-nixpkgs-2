From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.zope-contenttype: 4.6 -> 5.1
Date: Wed, 11 Oct 2023 02:20:48 +0000
Message-ID: <260333.patch.678b644bdc95@nixpkgs.nixlore.dev>
In-Reply-To: <260333@nixpkgs.nixlore.dev>
References: <260333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260333/commits/678b644bdc95ae84add9628e5e0fb1d9968310ea
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.contenttype/blob/5.1/CHANGES.rst
---
 .../python-modules/zope-contenttype/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-contenttype/default.nix b/pkgs/development/python-modules/zope-contenttype/default.nix
index 5e05ccb6c519..c9d88d056eea 100644
--- a/pkgs/development/python-modules/zope-contenttype/default.nix
+++ b/pkgs/development/python-modules/zope-contenttype/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , setuptools
 , zope_testrunner
 , pytestCheckHook
@@ -8,13 +9,15 @@
 
 buildPythonPackage rec {
   pname = "zope-contenttype";
-  version = "4.6";
+  version = "5.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     pname = "zope.contenttype";
     inherit version;
-    hash = "sha256-NnVoeLxSWzY2TQ1b2ZovCw/TuaUND+m73Eqxs4rCOAA=";
+    hash = "sha256-AAHvG2XKZQUZBW3OUwxY0LOWlXzPBQIyPIoVSdtk0xc=";
   };
 
   nativeBuildInputs = [
