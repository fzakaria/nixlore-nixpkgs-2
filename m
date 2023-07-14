From: "thyol" <thyol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python30Packages.pyrodigal: init at 2.2.0
Date: Fri, 14 Jul 2023 20:52:41 +0000
Message-ID: <243541.patch.bb81d55a813b@nixpkgs.nixlore.dev>
In-Reply-To: <243541@nixpkgs.nixlore.dev>
References: <243541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243541/commits/bb81d55a813b0a8e23f2fb3f456c945cef694af0
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrodigal/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrodigal/default.nix

diff --git a/pkgs/development/python-modules/pyrodigal/default.nix b/pkgs/development/python-modules/pyrodigal/default.nix
new file mode 100644
index 000000000000..ba0a17503e77
--- /dev/null
+++ b/pkgs/development/python-modules/pyrodigal/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, cython
+, archspec
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "pyrodigal";
+  version = "2.2.0";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "pyrodigal";
+    inherit version;
+    hash = "sha256-1RZXeqb4F3ryDRdsB1e7zhc2Ha+1z/wosqMs/xJWwyU=";
+  };
+
+  propagatedBuildInputs = [ archspec ];
+
+  nativeBuildInputs = [ cython ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyrodigal" ];
+
+  sandboxProfile = ''
+    # Used by archspec to detect the CPU when importing pyrodigal.
+    (allow process-exec (literal "/usr/sbin/sysctl"))
+  '';
+
+  meta = {
+    description = "Cython bindings and Python interface to Prodigal, an ORF finder for genomes and metagenomes";
+    homepage = "https://github.com/althonos/pyrodigal";
+    license = lib.licenses.gpl3Only;
+    changelog = "https://github.com/althonos/pyrodigal/blob/v${version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ thyol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a94ab6135041..a27f8351cb8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7772,6 +7772,8 @@ self: super: with self; {
 
   pyproject-hooks = callPackage ../development/python-modules/pyproject-hooks { };
 
+  pyrodigal = callPackage ../development/python-modules/pyrodigal { };
+
   pypsrp = callPackage ../development/python-modules/pypsrp { };
 
   phpserialize = callPackage ../development/python-modules/phpserialize { };
