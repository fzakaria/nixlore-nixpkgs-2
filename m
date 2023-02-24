From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] python310Packages.napari-console: add pythonImportsCheck
Date: Fri, 24 Feb 2023 20:33:29 +0000
Message-ID: <218077.patch.2652ef1e6936@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/2652ef1e69360ddfe54ff4c16f47e03d21b05367
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari-console/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
index 59fcd9c36e99..3f4bfd88f27f 100644
--- a/pkgs/development/python-modules/napari-console/default.nix
+++ b/pkgs/development/python-modules/napari-console/default.nix
@@ -6,7 +6,6 @@
 , ipython
 , napari-plugin-engine
 , pytest
-, pytestCheckHook
 , pythonOlder
 , qtconsole
 , setuptools-scm
@@ -42,9 +41,8 @@ buildPythonPackage rec {
     qtconsole
   ];
 
-  chechInputs = [
-    pytestCheckHook
-  ];
+  # Circular dependency: napari
+  doCheck = false;
 
   pythonImportsCheck = [
     "napari_console"
