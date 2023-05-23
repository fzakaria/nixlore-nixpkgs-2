From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.calplot: init at 0.1.7.5
Date: Tue, 23 May 2023 15:45:33 +0000
Message-ID: <233636.patch.fcad530465f5@nixpkgs.nixlore.dev>
In-Reply-To: <233636@nixpkgs.nixlore.dev>
References: <233636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233636/commits/fcad530465f52fb58f1fc7ce79c31fe7cc9406b8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/calplot/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/calplot/default.nix

diff --git a/pkgs/development/python-modules/calplot/default.nix b/pkgs/development/python-modules/calplot/default.nix
new file mode 100644
index 000000000000..097065c5555a
--- /dev/null
+++ b/pkgs/development/python-modules/calplot/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, matplotlib
+, numpy
+, pandas
+}:
+
+buildPythonPackage rec {
+  pname = "calplot";
+  version = "0.1.7.5";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "tomkwok";
+    repo = "calplot";
+    rev = version;
+    hash = "sha256-+S7LwXNSQqpqwsoQ82hX+7ndKqN/ZfYrCOQuCnqmZP0=";
+  };
+
+  propagatedBuildInputs = [
+    matplotlib
+    numpy
+    pandas
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "calplot" ];
+
+  meta = with lib; {
+    description = "Calendar heatmaps from Pandas time series data";
+    homepage = "https://github.com/tomkwok/calplot";
+    changelog = "https://github.com/tomkwok/calplot/blob/${src.rev}/CHANGES.rst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b6c85c209ad..f39eddd8b08c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1605,6 +1605,8 @@ self: super: with self; {
 
   calmjs-parse = callPackage ../development/python-modules/calmjs-parse { };
 
+  calplot = callPackage ../development/python-modules/calplot { };
+
   calysto = callPackage ../development/python-modules/calysto { };
 
   calysto-scheme = callPackage ../development/python-modules/calysto-scheme { };
