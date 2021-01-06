From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/68] octave.pkgs.symbolic: init at 2.9.0
Date: Wed, 06 Jan 2021 07:56:20 +0000
Message-ID: <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562/commits/c45d56ab7e6e5b3af94f5e496aa45d0ac30a4b8b
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/symbolic/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            | 16 +------
 2 files changed, 47 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/octave-modules/symbolic/default.nix

diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
new file mode 100644
index 000000000000..e40d27e7c385
--- /dev/null
+++ b/pkgs/development/octave-modules/symbolic/default.nix
@@ -0,0 +1,46 @@
+{ buildOctavePackage
+, lib
+, fetchurl
+# Octave's Python (Python 3)
+, python
+# Needed only to get the correct version of sympy needed
+, python2Packages
+}:
+
+let
+  # Need to use sympy 1.5.1 for https://github.com/cbm755/octsympy/issues/1023
+  # It has been addressed, but not merged yet.
+  # In the meantime, we create a Python environment with Python 3, its mpmath
+  # version and sympy 1.5 from python2Packages.
+  pythonEnv = (let
+      overridenPython = let
+        packageOverrides = self: super: {
+          sympy = super.sympy.overridePythonAttrs (old: rec {
+            version = python2Packages.sympy.version;
+            src = python2Packages.sympy.src;
+          });
+        };
+      in python.override {inherit packageOverrides; self = overridenPython; };
+    in overridenPython.withPackages (ps: [
+      ps.sympy
+      ps.mpmath
+    ]));
+
+in buildOctavePackage rec {
+  pname = "symbolic";
+  version = "2.9.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "1jr3kg9q6r4r4h3hiwq9fli6wsns73rqfzkrg25plha9195c97h8";
+  };
+
+  propagatedBuildInputs = [ pythonEnv ];
+
+  meta = with lib; {
+    homepage = "https://octave.sourceforge.io/symbolic/index.html";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ KarlJoad ];
+    description = "Adds symbolic calculation features to GNU Octave";
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index ef5d83b67919..73d514bcb0f2 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -95,21 +95,7 @@ makeScope newScope (self:
     signal = callPackage ../development/octave-modules/signal { };
 
     symbolic = callPackage ../development/octave-modules/symbolic {
-      # Need to use sympy 1.5.1 for https://github.com/cbm755/octsympy/issues/1023
-      # It has been addressed, but not merged yet.
-      pythonEnv = (let
-        overridenPython = let
-          packageOverrides = self: super: {
-            sympy = super.sympy.overridePythonAttrs (old: rec {
-              version = pkgs.python2Packages.sympy.version;
-              src = pkgs.python2Packages.sympy.src;
-            });
-          };
-        in python.override {inherit packageOverrides; self = overridenPython; };
-      in overridenPython.withPackages (ps: [
-        ps.sympy
-        ps.mpmath
-      ]));
+      inherit (octave) python;
     };
 
   })
