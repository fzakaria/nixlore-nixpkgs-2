From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.eliot: init at 1.12.0
Date: Thu, 18 Jun 2020 16:51:50 +0000
Message-ID: <91049.patch.4aa6415d112f@nixpkgs.nixlore.dev>
In-Reply-To: <91049@nixpkgs.nixlore.dev>
References: <91049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91049/commits/4aa6415d112f64724fe2295382d2cb101259a0b1
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eliot/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/eliot/default.nix

diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
new file mode 100644
index 000000000000..119d3f4a523f
--- /dev/null
+++ b/pkgs/development/python-modules/eliot/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, zope_interface
+, pyrsistent
+, boltons
+, cffi
+, six
+}:
+
+let
+  pname = "eliot";
+  version = "1.12.0";
+
+in buildPythonPackage {
+  inherit pname version;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "tuFtikOSysa9BzWKrvFAxQBZqwD8ExcQEoEOM+HZS3E=";
+  };
+
+  # Has a huge dependency graph for tests
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    zope_interface
+    pyrsistent
+    boltons
+    cffi
+    six
+  ];
+
+  meta = {
+    description = "Eliot: the logging system that tells you *why* it happened.";
+    homepage = "https://eliot.reathedocs.io";
+    license = lib.licenses.asl20;
+    maintainers = [  ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 331f7292b930..5d52c6aabb0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2778,6 +2778,8 @@ in {
 
   elementpath = callPackage ../development/python-modules/elementpath { };
 
+  eliot = callPackage ../development/python-modules/eliot { };
+
   entrypoints = callPackage ../development/python-modules/entrypoints { };
 
   envisage = callPackage ../development/python-modules/envisage { };
