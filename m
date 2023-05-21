From: "SaltyKitkat" <56984513+SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PythonPackages.lbmpy: init at 1.2
Date: Sun, 21 May 2023 07:24:34 +0000
Message-ID: <233166.patch.50b71ef0d26e@nixpkgs.nixlore.dev>
In-Reply-To: <233166@nixpkgs.nixlore.dev>
References: <233166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233166/commits/50b71ef0d26eaa81e8e9d811b13d3d5f003168c7
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lbmpy/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/lbmpy/default.nix

diff --git a/pkgs/development/python-modules/lbmpy/default.nix b/pkgs/development/python-modules/lbmpy/default.nix
new file mode 100644
index 000000000000..d1a6ef671311
--- /dev/null
+++ b/pkgs/development/python-modules/lbmpy/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, sympy
+}:
+
+buildPythonPackage rec {
+  pname = "lbmpy";
+  version = "1.2";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-351AUGumRkHbLq1BSpU13lr4W3da4LxGabHX24TYqYw=";
+  };
+
+  # todo: requires pystencils, which has not been packed
+  propagatedBuildInputs = [ numpy sympy ];
+
+  pythonImportsCheck = [ "lbmpy" ];
+
+  meta = with lib; {
+    description = "Code Generation for Lattice Boltzmann Methods";
+    homepage = "https://pypi.org/project/lbmpy/";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebccdd17911c..7ed42e128ec8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5510,6 +5510,8 @@ self: super: with self; {
 
   lazy-object-proxy = callPackage ../development/python-modules/lazy-object-proxy { };
 
+  lbmpy = callPackage ../development/python-modules/lbmpy { };
+
   lc7001 = callPackage ../development/python-modules/lc7001 { };
 
   lcgit = callPackage ../development/python-modules/lcgit { };
