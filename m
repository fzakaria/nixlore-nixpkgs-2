From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.ruamel-yaml: add changelog to meta
Date: Fri, 04 Aug 2023 20:10:32 +0000
Message-ID: <247202.patch.486ca274c3b5@nixpkgs.nixlore.dev>
In-Reply-To: <247202@nixpkgs.nixlore.dev>
References: <247202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247202/commits/486ca274c3b5f179c5f20c26c253c69ddeabfcef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruamel-yaml/default.nix     | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
index 715a0bfebed7..18fe82981d42 100644
--- a/pkgs/development/python-modules/ruamel-yaml/default.nix
+++ b/pkgs/development/python-modules/ruamel-yaml/default.nix
@@ -16,17 +16,23 @@ buildPythonPackage rec {
     hash = "sha256-7JOQY3YZFOFFQpcqXLptM8I7CFmrY0L2HPBwz8YA78I=";
   };
 
-  # Tests use relative paths
-  doCheck = false;
+  propagatedBuildInputs = [
+    ruamel-base
+  ] ++ lib.optional (!isPyPy) [
+    ruamel-yaml-clib
+  ];
 
-  propagatedBuildInputs = [ ruamel-base ]
-    ++ lib.optional (!isPyPy) ruamel-yaml-clib;
+  pythonImportsCheck = [
+    "ruamel.yaml"
+  ];
 
-  pythonImportsCheck = [ "ruamel.yaml" ];
+  # Tests use relative paths
+  doCheck = false;
 
   meta = with lib; {
     description = "YAML parser/emitter that supports roundtrip preservation of comments, seq/map flow style, and map key order";
-    homepage = "https://sourceforge.net/projects/ruamel-yaml/";
+    homepage = "https://yaml.readthedocs.io";
+    changelog = "https://sourceforge.net/p/ruamel-yaml/code/ci/${version}/tree/CHANGES";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
