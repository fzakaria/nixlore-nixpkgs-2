From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.enaml: disable on unsupported Python releases
Date: Thu, 13 Apr 2023 06:40:16 +0000
Message-ID: <225972.patch.5171e6a35646@nixpkgs.nixlore.dev>
In-Reply-To: <225972@nixpkgs.nixlore.dev>
References: <225972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225972/commits/5171e6a356467585a40d8e1b09ae983ab9bb001d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/development/python-modules/enaml/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/enaml/default.nix b/pkgs/development/python-modules/enaml/default.nix
index cdbe4ab05912..6d6d596e80b4 100644
--- a/pkgs/development/python-modules/enaml/default.nix
+++ b/pkgs/development/python-modules/enaml/default.nix
@@ -8,13 +8,18 @@
 , pegen
 , ply
 , qtpy
+, setuptools
 , setuptools-scm
+, pythonOlder
 , sip_4
 }:
 
 buildPythonPackage rec {
   pname = "enaml";
   version = "0.16.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "nucleic";
@@ -26,6 +31,7 @@ buildPythonPackage rec {
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   nativeBuildInputs = [
+    setuptools
     setuptools-scm
   ];
 
@@ -40,7 +46,6 @@ buildPythonPackage rec {
     sip_4
   ];
 
-
   # qt bindings cannot be found during tests
   doCheck = false;
 
