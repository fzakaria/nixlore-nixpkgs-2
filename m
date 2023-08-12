From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pyqt-builder: 1.14.1 -> 1.15.2
Date: Sat, 12 Aug 2023 19:21:19 +0000
Message-ID: <248760.patch.ab5780d323d8@nixpkgs.nixlore.dev>
In-Reply-To: <248760@nixpkgs.nixlore.dev>
References: <248760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248760/commits/ab5780d323d8f4ea51c3f73ba79a55fd8cc35428
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: rewine <lhongxu@outlook.com>
---
 .../python-modules/pyqt-builder/default.nix   | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt-builder/default.nix b/pkgs/development/python-modules/pyqt-builder/default.nix
index 0227aa102331..345b5aa13a1e 100644
--- a/pkgs/development/python-modules/pyqt-builder/default.nix
+++ b/pkgs/development/python-modules/pyqt-builder/default.nix
@@ -1,15 +1,28 @@
-{ lib, fetchPypi, buildPythonPackage, packaging, sip }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, packaging
+, setuptools
+, sip
+, wheel
+}:
 
 buildPythonPackage rec {
   pname = "pyqt-builder";
-  version = "1.14.1";
+  version = "1.15.2";
+  format = "pyproject";
 
   src = fetchPypi {
     pname = "PyQt-builder";
     inherit version;
-    hash = "sha256-g7w+MAr/i0FAWAS2qcKRM4mrWcSK2fDLhYSm73O8pQI=";
+    hash = "sha256-dGz+g8A+v/RFjUeKHAZxR5Dvk+RY7NWii8KDe6yI63Q=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
   propagatedBuildInputs = [ packaging sip ];
 
   pythonImportsCheck = [ "pyqtbuild" ];
