From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3packages.sip: 4.19.24 -> 5.5.0.dev2010041444
Date: Sat, 10 Oct 2020 07:36:21 +0000
Message-ID: <100129.patch.b80cc24ba963@nixpkgs.nixlore.dev>
In-Reply-To: <100129@nixpkgs.nixlore.dev>
References: <100129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100129/commits/b80cc24ba9630a0a92b24a8b36ea96bd16774532
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sip/default.nix            | 51 +++++++++----------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index 0027c1c0ba5f..67735526ea64 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -1,44 +1,41 @@
-{ lib, fetchurl, buildPythonPackage, python, isPyPy, sip-module ? "sip" }:
+{ lib
+, fetchurl
+, buildPythonPackage
+, isPyPy
+, packaging
+, toml
+, pythonOlder
+, python
+}:
 
 buildPythonPackage rec {
-  pname = sip-module;
-  version = "4.19.24";
-  format = "other";
+  pname = "sip";
+  # Latest stable. No idea why they call it "dev".
+  version = "5.5.0.dev2010041444";
 
-  disabled = isPyPy;
+  disabled = pythonOlder "3.5" || isPyPy;
 
   src = fetchurl {
-    url = "https://www.riverbankcomputing.com/static/Downloads/sip/${version}/sip-${version}.tar.gz";
-    sha256 = "1ra15vb5i9gkg2vdvh16cq9x2mmzw1yi3xphxs8q34q1pf83gkgd";
+    url = "https://www.riverbankcomputing.com/static/Downloads/sip/sip-${version}.tar.gz";
+    sha256 = "sha256-MNUzjRIuVVTZmRzjCAQwvcSZtlyfJ6W+ZacHfBv9c7g=";
   };
 
-  configurePhase = ''
-    ${python.executable} ./configure.py \
-      --sip-module ${sip-module} \
-      -d $out/${python.sitePackages} \
-      -b $out/bin -e $out/include
-  '';
+  propagatedBuildInputs = [
+    packaging
+    toml
+  ];
 
-  enableParallelBuilding = true;
+  pythonImportsCheck = [
+    "sipbuild"
+  ];
 
-  installCheckPhase = let
-    modules = [
-      sip-module
-      "sipconfig"
-    ];
-    imports = lib.concatMapStrings (module: "import ${module};") modules;
-  in ''
-    echo "Checking whether modules can be imported..."
-    PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH ${python.interpreter} -c "${imports}"
-  '';
-
-  doCheck = true;
+  # No tests in archive
+  doCheck = false;
 
   meta = with lib; {
     description = "Creates C++ bindings for Python modules";
     homepage    = "http://www.riverbankcomputing.co.uk/";
     license     = licenses.gpl2Plus;
     maintainers = with maintainers; [ lovek323 sander ];
-    platforms   = platforms.all;
   };
 }
