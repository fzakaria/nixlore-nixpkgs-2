From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molecule: add missing build dependencies
Date: Sun, 27 Aug 2023 08:09:43 +0000
Message-ID: <251730.patch.925de2f55855@nixpkgs.nixlore.dev>
In-Reply-To: <251730@nixpkgs.nixlore.dev>
References: <251730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251730/commits/925de2f55855c088fdbcc6fbdee5c6d97834d2e1
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molecule/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index c7432d3aad31f..7aa314306e931 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -11,8 +11,10 @@
 , pluggy
 , rich
 , setuptools
+, setuptools-scm
 , yamllint
 , wcmatch
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -25,6 +27,12 @@ buildPythonPackage rec {
     hash = "sha256-ssARHVtEp3pW7364WhxhtHAWW5fRFXiioWgEczTI3yM=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
   propagatedBuildInputs = [
     ansible-compat
     ansible-core
@@ -38,10 +46,6 @@ buildPythonPackage rec {
     wcmatch
   ] ++ lib.optional withPlugins molecule-plugins;
 
-  nativeBuildInputs = [
-    setuptools
-  ];
-
   pythonImportsCheck = [ "molecule" ];
 
   # tests can't be easily run without installing things from ansible-galaxy
