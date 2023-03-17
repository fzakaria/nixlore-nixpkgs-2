From: "Georges" <georges.alkhouri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cyclonedx-python: 0.4.3 -> 3.11.0
Date: Fri, 17 Mar 2023 20:44:02 +0000
Message-ID: <221722.patch.b64ce3b5ea4f@nixpkgs.nixlore.dev>
In-Reply-To: <221722@nixpkgs.nixlore.dev>
References: <221722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221722/commits/b64ce3b5ea4f6d83668ec7efddcd3cda9cc7b788
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cyclonedx-python/default.nix | 40 +++++++++++---------
 pkgs/top-level/all-packages.nix              |  2 +-
 pkgs/top-level/python-packages.nix           |  2 +
 3 files changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/misc/cyclonedx-python/default.nix b/pkgs/tools/misc/cyclonedx-python/default.nix
index 97dfd8310da5..19d49509d718 100644
--- a/pkgs/tools/misc/cyclonedx-python/default.nix
+++ b/pkgs/tools/misc/cyclonedx-python/default.nix
@@ -1,34 +1,38 @@
 { lib
-, python3
+, buildPythonPackage
 , fetchFromGitHub
+, pythonOlder
+, poetry-core
+, setuptools
+, cyclonedx-python-lib
+, packageurl-python
+, importlib-metadata
+, pip-requirements-parser
+, toml
 }:
-python3.pkgs.buildPythonApplication rec {
+ buildPythonPackage rec {
   pname = "cyclonedx-python";
-  version = "0.4.3";
+  version = "3.11.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cyclonedx-python";
     rev = "v${version}";
-    sha256 = "BvG4aWBMsllW2L4lLsiRFUCPjgoDpHxN49fsUFdg7tQ=";
+    sha256 = "sha256-uYXkS4aGCJDjUrUrF/koBc4rA8H4tJQzC8COt9AD+b0=";
   };
 
-  # They pin versions for exact version numbers because "A bill-of-material such
-  # as CycloneDX expects exact version numbers" -- but that's unnecessary with
-  # Nix.
-  preBuild = ''
-    sed "s@==.*'@'@" -i setup.py
-  '';
+  nativeBuildInputs = [poetry-core];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = [
+    cyclonedx-python-lib
     packageurl-python
-    requests
-    xmlschema
+    importlib-metadata
+    pip-requirements-parser
     setuptools
-    requirements-parser
-    packaging
-    chardet
-    jsonschema
+    toml
   ];
 
   # the tests want access to the cyclonedx binary
@@ -42,6 +46,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Creates CycloneDX Software Bill of Materials (SBOM) from Python projects";
     homepage = "https://github.com/CycloneDX/cyclonedx-python";
     license = licenses.asl20;
-    maintainers = teams.determinatesystems.members;
+    maintainers = teams.determinatesystems.members ++ [ maintainers.georgesalkhouri ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6213897591f..37ce7ef5cb43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3153,7 +3153,7 @@ with pkgs;
 
   cyclonedx-gomod = callPackage ../tools/security/cyclonedx-gomod { };
 
-  cyclonedx-python = callPackage ../tools/misc/cyclonedx-python { };
+  cyclonedx-python = with python3Packages; toPythonApplication cyclonedx-python;
 
   dcap = callPackage ../tools/networking/dcap { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 797d29ed14db..5e84061d9693 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2189,6 +2189,8 @@ self: super: with self; {
 
   cycler = callPackage ../development/python-modules/cycler { };
 
+  cyclonedx-python = callPackage ../tools/misc/cyclonedx-python { };
+
   cyclonedx-python-lib = callPackage ../development/python-modules/cyclonedx-python-lib { };
 
   cymem = callPackage ../development/python-modules/cymem { };
