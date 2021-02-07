From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] python.pkgs.ufl: init at dolfin's version
Date: Sun, 07 Feb 2021 04:40:43 +0000
Message-ID: <112262.patch.92e8c1db7c2e@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/92e8c1db7c2eb764e6082a8c3aa820ac934f369b
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python.pkgs.ufl: get licenses correct

python.pkgs.ufl: use with lib

python.pkgs.ufl: correct licenses

python.pkgs.ufl: add pythonImportsCheck
---
 .../python-modules/ufl/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/ufl/default.nix

diff --git a/pkgs/development/python-modules/ufl/default.nix b/pkgs/development/python-modules/ufl/default.nix
new file mode 100644
index 000000000000..7cd3a4b19308
--- /dev/null
+++ b/pkgs/development/python-modules/ufl/default.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, lib
+, fetchurl
+, python3Packages
+, dolfin
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "ufl";
+  inherit (dolfin) version;
+
+  src = fetchurl {
+    url = "https://bitbucket.org/fenics-project/ufl/downloads/ufl-${version}.tar.gz";
+    sha256 = "04daxwg4y9c51sdgvwgmlc82nn0fjw7i2vzs15ckdc7dlazmcfi1";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ numpy six ];
+
+  checkInputs = with python3Packages; [ pytest ];
+
+  checkPhase = ''
+    runHook preCheck
+    py.test test/
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "ufl" ];
+
+  meta = with lib; {
+    description = "A domain-specific language for finite element variational forms";
+    homepage = "https://fenicsproject.org/";
+    license = with licenses; [ lgpl3Plus ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce35f6951021..aaf18299f16f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8405,6 +8405,8 @@ in {
     inherit (pkgs.xorg) libX11 libXext;
   };
 
+  ufl = callPackage ../development/python-modules/ufl { };
+
   ufonormalizer = callPackage ../development/python-modules/ufonormalizer { };
 
   ufoprocessor = callPackage ../development/python-modules/ufoprocessor { };
