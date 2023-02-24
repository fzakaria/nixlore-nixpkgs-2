From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] python310Packages.napari-svg: equalize
Date: Fri, 24 Feb 2023 20:33:22 +0000
Message-ID: <218077.patch.f4cdbedf907d@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/f4cdbedf907d33d27534df14ac714dec0e4eea6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-svg/default.nix     | 32 +++++++++++++------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/napari-svg/default.nix b/pkgs/development/python-modules/napari-svg/default.nix
index 1a5eb1ee4be5..5aad169bbef4 100644
--- a/pkgs/development/python-modules/napari-svg/default.nix
+++ b/pkgs/development/python-modules/napari-svg/default.nix
@@ -1,26 +1,38 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, imageio
+, napari-plugin-engine
 , setuptools-scm
-, pytestCheckHook
 , vispy
-, napari-plugin-engine
-, imageio
-}: buildPythonPackage rec {
+}:
+
+buildPythonPackage rec {
   pname = "napari-svg";
   version = "0.1.5";
+
   src = fetchFromGitHub {
     owner = "napari";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-20NLi6JTugP+hxqF2AnhSkuvhkGGbeG+tT3M2SZbtRc=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-20NLi6JTugP+hxqF2AnhSkuvhkGGbeG+tT3M2SZbtRc=";
   };
-  nativeBuildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [ vispy napari-plugin-engine imageio ];
-  nativeCheckInputs = [ pytestCheckHook ];
-  doCheck = false; # Circular dependency: napari
+
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    vispy
+    napari-plugin-engine
+    imageio
+  ];
+
+  # Circular dependency: napari
+  doCheck = false;
+
   meta = with lib; {
     description = "A plugin for writing svg files from napari";
     homepage = "https://github.com/napari/napari-svg";
