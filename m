From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] python.pkgs.dijitso: init at dolfin's version
Date: Sun, 07 Feb 2021 04:40:40 +0000
Message-ID: <112262.patch.069dd8456ec0@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/069dd8456ec04681b00bd156bafdc4b3c9d7b23f
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python.pkgs.dijitso: get licenses correct

python.pkgs.dijitso: use with lib

python.pkgs.dijitso: correct licenses

python.pkgs.dijitso: add pythonImportsCheck
---
 .../python-modules/dijitso/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/dijitso/default.nix

diff --git a/pkgs/development/python-modules/dijitso/default.nix b/pkgs/development/python-modules/dijitso/default.nix
new file mode 100644
index 000000000000..8048e6573087
--- /dev/null
+++ b/pkgs/development/python-modules/dijitso/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, lib
+, fetchurl
+, python3Packages
+, dolfin
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "dijitso";
+  inherit (dolfin) version;
+
+  src = fetchurl {
+    url = "https://bitbucket.org/fenics-project/dijitso/downloads/dijitso-${version}.tar.gz";
+    sha256 = "1ncgbr0bn5cvv16f13g722a0ipw6p9y6p4iasxjziwsp8kn5x97a";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ numpy six ];
+  checkInputs = with python3Packages; [ pytest ];
+
+  preCheck = ''
+    export HOME=$PWD
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    py.test test/
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "dijitso" ];
+
+  meta = with lib; {
+    description = "Distributed just-in-time shared library building";
+    homepage = "https://fenicsproject.org/";
+    license = with licenses; [ lgpl3Plus ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21eacfb16c28..5daf81d22023 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1825,6 +1825,8 @@ in {
 
   digi-xbee = callPackage ../development/python-modules/digi-xbee { };
 
+  dijitso = callPackage ../development/python-modules/dijitso { };
+
   dill = callPackage ../development/python-modules/dill { };
 
   diofant = callPackage ../development/python-modules/diofant { };
