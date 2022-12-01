From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.signalslot: remove weakrefmethod
Date: Thu, 01 Dec 2022 18:27:01 +0000
Message-ID: <203980.patch.821c943d1b51@nixpkgs.nixlore.dev>
In-Reply-To: <203980@nixpkgs.nixlore.dev>
References: <203980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203980/commits/821c943d1b51753e901d5bfd3050626e89c12c43
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not needed by the package when on Python >= 3.4.

Also add a dependency on pytest-xdist as it's asked for by the package,
and it removes some warnings when running tests due to pytest reporting
on unknown configuration options consumed by pytest-xdist.
---
 .../python-modules/signalslot/default.nix     | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/signalslot/default.nix b/pkgs/development/python-modules/signalslot/default.nix
index 44f1c91fc435..8c3dfc8bb58f 100644
--- a/pkgs/development/python-modules/signalslot/default.nix
+++ b/pkgs/development/python-modules/signalslot/default.nix
@@ -2,43 +2,53 @@
 , lib
 , buildPythonPackage
 , fetchPypi
+, pythonRelaxDepsHook
 , contexter
 , eventlet
 , mock
+, pytest-xdist
 , pytestCheckHook
 , six
-, weakrefmethod
 }:
 
 buildPythonPackage rec {
   pname = "signalslot";
   version = "0.1.2";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-Z26RPNau+4719e82jMhb2LyIR6EvsANI8r3+eKuw494=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "--pep8 --cov" "" \
+      --replace "--cov-report html" ""
+  '';
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
     contexter
     six
-    weakrefmethod
+  ];
+
+  pythonRemoveDeps = [
+    "weakrefmethod" # needed until https://github.com/Numergy/signalslot/pull/17
   ];
 
   checkInputs = [
     eventlet
     mock
+    pytest-xdist
     pytestCheckHook
   ];
 
   pythonImportsCheck = [ "signalslot" ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "--pep8 --cov" "" \
-      --replace "--cov-report html" ""
-  '';
-
   meta = with lib; {
     description = "Simple Signal/Slot implementation";
     homepage = "https://github.com/numergy/signalslot";
