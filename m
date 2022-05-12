From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/64] treewide: fix misspellings of "dependency"
Date: Thu, 12 May 2022 06:17:35 +0000
Message-ID: <172663.patch.123c80642512@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/123c806425128a2eeb79e07c4db3644f0b771c19
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/pynac/default.nix             | 2 +-
 pkgs/development/gnuradio-modules/mkDerivation.nix           | 2 +-
 pkgs/development/libraries/gssdp/tools.nix                   | 2 +-
 pkgs/development/python-modules/python-sat/default.nix       | 2 +-
 pkgs/development/python-modules/ruamel-yaml-clib/default.nix | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/math/pynac/default.nix b/pkgs/applications/science/math/pynac/default.nix
index 88515b92beaf..48c8e039a705 100644
--- a/pkgs/applications/science/math/pynac/default.nix
+++ b/pkgs/applications/science/math/pynac/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     description = "Python is Not a CAS -- modified version of Ginac";
     longDescription = ''
       Pynac -- "Python is Not a CAS" is a modified version of Ginac that
-      replaces the depency of GiNaC on CLN by a dependency instead of Python.
+      replaces the dependency of GiNaC on CLN by a dependency instead of Python.
       It is a lite version of GiNaC as well, not implementing all the features
       of the full GiNaC, and it is *only* meant to be used as a Python library.
     '';
diff --git a/pkgs/development/gnuradio-modules/mkDerivation.nix b/pkgs/development/gnuradio-modules/mkDerivation.nix
index 014968f82cc6..8f2b2217332c 100644
--- a/pkgs/development/gnuradio-modules/mkDerivation.nix
+++ b/pkgs/development/gnuradio-modules/mkDerivation.nix
@@ -18,7 +18,7 @@ let
     enableParallelBuilding = args.enableParallelBuilding or true;
     nativeBuildInputs = (args.nativeBuildInputs or []);
     # We add gnuradio and volk itself by default - most gnuradio based packages
-    # will not consider it a depenency worth mentioning and it will almost
+    # will not consider it a dependency worth mentioning and it will almost
     # always be needed
     buildInputs = (args.buildInputs or []) ++ [ unwrapped unwrapped.volk ];
   };
diff --git a/pkgs/development/libraries/gssdp/tools.nix b/pkgs/development/libraries/gssdp/tools.nix
index 36bc56429008..74d81bd8382f 100644
--- a/pkgs/development/libraries/gssdp/tools.nix
+++ b/pkgs/development/libraries/gssdp/tools.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     # Allow building tools separately from the library.
-    # This is needed to break the depenency cycle.
+    # This is needed to break the dependency cycle.
     (substituteAll {
       src = ./standalone-tools.patch;
       inherit version;
diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index 43b5e635294b..baa434f54064 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -29,7 +29,7 @@ EOF
   '';
 
   meta = with lib; {
-    description = "Toolkit to provide interface for various SAT (without optional dependancy py-aiger-cnf)";
+    description = "Toolkit to provide interface for various SAT (without optional dependency py-aiger-cnf)";
     homepage = "https://github.com/pysathq/pysat";
     license = licenses.mit;
     maintainers = [ maintainers.marius851000 ];
diff --git a/pkgs/development/python-modules/ruamel-yaml-clib/default.nix b/pkgs/development/python-modules/ruamel-yaml-clib/default.nix
index 143452274abb..659a56b634d0 100644
--- a/pkgs/development/python-modules/ruamel-yaml-clib/default.nix
+++ b/pkgs/development/python-modules/ruamel-yaml-clib/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   # no tests
   doCheck = false;
 
-  # circular depedency with ruamel-yaml
+  # circular dependency with ruamel-yaml
   # pythonImportsCheck = [ "_ruamel_yaml" ];
 
   meta = with lib; {
