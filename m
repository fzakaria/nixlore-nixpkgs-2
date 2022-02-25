From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.rbfopt: init at 4.2.3
Date: Fri, 25 Feb 2022 22:41:21 +0000
Message-ID: <161892.patch.75dc37e99a20@nixpkgs.nixlore.dev>
In-Reply-To: <161892@nixpkgs.nixlore.dev>
References: <161892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161892/commits/75dc37e99a200442cb84e002b8c4da66868a84a7
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rbfopt/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/rbfopt/default.nix

diff --git a/pkgs/development/python-modules/rbfopt/default.nix b/pkgs/development/python-modules/rbfopt/default.nix
new file mode 100644
index 000000000000..8ce02374862b
--- /dev/null
+++ b/pkgs/development/python-modules/rbfopt/default.nix
@@ -0,0 +1,48 @@
+{ lib, buildPythonPackage, fetchPypi, nose2, numpy, pyomo, scipy, bonmin, ipopt }:
+
+buildPythonPackage rec {
+  pname = "rbfopt";
+  version = "4.2.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Q0iGUWMQBSFtvNkSYk4JgvC+eIrLqFiPB9ZwYppmtNE=";
+  };
+
+  postPatch = ''
+    # patch in the absolute paths
+    # note that tests for rbfopt_settings.py ensure the default values match the actual
+    # value, so we have to patch those as well
+    substituteInPlace src/rbfopt/rbfopt_settings.py \
+      --replace "minlp_solver_path='bonmin'," "minlp_solver_path='${bonmin}/bin/bonmin'," \
+      --replace "nlp_solver_path='ipopt'," "nlp_solver_path='${ipopt}/bin/ipopt'," \
+      --replace "Default 'bonmin'." "Default '${bonmin}/bin/bonmin'." \
+      --replace "Default 'ipopt'." "Default '${ipopt}/bin/ipopt'."
+  '';
+
+  propagatedBuildInputs = [
+    nose2
+    numpy
+    pyomo
+    scipy
+  ];
+
+  checkInputs = [
+    nose2
+  ];
+
+  # tests never finish
+  # see https://github.com/coin-or/rbfopt/issues/44
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "rbfopt"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/coin-or/rbfopt";
+    description = "A Python library for black-box optimization (also known as derivative-free optimization)";
+    maintainers = with maintainers; [ aanderse ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bbcbf20fc70b..c83b08d7676e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8587,6 +8587,8 @@ in {
 
   rawkit = callPackage ../development/python-modules/rawkit { };
 
+  rbfopt = callPackage ../development/python-modules/rbfopt { };
+
   rbtools = callPackage ../development/python-modules/rbtools { };
 
   rcssmin = callPackage ../development/python-modules/rcssmin { };
