From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_pythonPackages.gbulb,_pythonPackages.pygtkspellchec?= =?utf-8?q?k:_fix_SkyTemple=E2=80=99s_dependancies?=
Date: Sat, 27 Aug 2022 09:42:36 +0000
Message-ID: <188479.patch.24b2c113c237@nixpkgs.nixlore.dev>
In-Reply-To: <188479@nixpkgs.nixlore.dev>
References: <188479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188479/commits/24b2c113c237951d7dddcbeb208a678e847f0247
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gbulb/default.nix           | 2 +-
 pkgs/development/python-modules/pygtkspellcheck/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gbulb/default.nix b/pkgs/development/python-modules/gbulb/default.nix
index a13dc09262fd..cb6acd3165fc 100644
--- a/pkgs/development/python-modules/gbulb/default.nix
+++ b/pkgs/development/python-modules/gbulb/default.nix
@@ -21,11 +21,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pygobject3
+    gtk3
   ];
 
   checkInputs = [
     pytestCheckHook
-    gtk3
     gobject-introspection
   ];
 
diff --git a/pkgs/development/python-modules/pygtkspellcheck/default.nix b/pkgs/development/python-modules/pygtkspellcheck/default.nix
index a22436ba6273..07dfb52c2d21 100644
--- a/pkgs/development/python-modules/pygtkspellcheck/default.nix
+++ b/pkgs/development/python-modules/pygtkspellcheck/default.nix
@@ -9,8 +9,8 @@ buildPythonPackage rec {
     sha256 = "sha256-kfhoOLnKbA9jH4DUtQw0nATjK21pMNxyAOzYDLQkR4U=";
   };
 
-  nativeBuildInputs = [ gobject-introspection gtk3 ];
-  propagatedBuildInputs = [ pyenchant pygobject3 ];
+  nativeBuildInputs = [ gobject-introspection ];
+  propagatedBuildInputs = [ pyenchant pygobject3 gtk3 ];
 
   doCheck = false; # there are no tests
   pythonImportsCheck = [ "gtkspellcheck" ];
