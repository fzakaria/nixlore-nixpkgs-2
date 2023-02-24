From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] python310Packages.napari-console: 0.0.4 -> 0.0.7
Date: Fri, 24 Feb 2023 20:33:34 +0000
Message-ID: <218077.patch.5181d1693d48@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/5181d1693d487e299e44b5d1938117d83c8912ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-console/default.nix            | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
index 3f4bfd88f27f..acefdcc14bca 100644
--- a/pkgs/development/python-modules/napari-console/default.nix
+++ b/pkgs/development/python-modules/napari-console/default.nix
@@ -5,7 +5,6 @@
 , ipykernel
 , ipython
 , napari-plugin-engine
-, pytest
 , pythonOlder
 , qtconsole
 , setuptools-scm
@@ -13,8 +12,8 @@
 
 buildPythonPackage rec {
   pname = "napari-console";
-  version = "0.0.4";
-  format = "setuptools";
+  version = "0.0.7";
+  format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
@@ -22,7 +21,7 @@ buildPythonPackage rec {
     owner = "napari";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-aVdYOzkZ+dqB680oDjNCg6quXU+QgUZI09E/MSTagyA=";
+    hash = "sha256-vHLCVMgrcs54pGb48wQpc0h7QBIfE6r7hCSoDNI3QvA=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -31,13 +30,11 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  # setup.py somehow requires pytest
   propagatedBuildInputs = [
     imageio
     ipykernel
     ipython
     napari-plugin-engine
-    pytest
     qtconsole
   ];
 
