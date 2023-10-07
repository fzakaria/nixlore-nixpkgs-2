From: "Aaron VonderHaar" <gruen0aermel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cruft: init at 2.15.0
Date: Sat, 07 Oct 2023 06:45:55 +0000
Message-ID: <259529.patch.718846995b86@nixpkgs.nixlore.dev>
In-Reply-To: <259529@nixpkgs.nixlore.dev>
References: <259529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259529/commits/718846995b86c0e187e0133d301a2f482db72f8b
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cruft.github.io/cruft/
---
 .../python-modules/cruft/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/cruft/default.nix

diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
new file mode 100644
index 000000000000..2fb271984aae
--- /dev/null
+++ b/pkgs/development/python-modules/cruft/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonPackage, fetchPypi, poetry-core
+, click, cookiecutter, gitpython, importlib-metadata, toml, typer
+}:
+
+buildPythonPackage rec {
+  pname = "cruft";
+  version = "2.15.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-mAKvZgN0GGVefktvMLUxWR4HYZObP/XdRdJ8Oj9Yir4=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+  propagatedBuildInputs = [
+    click
+    cookiecutter
+    gitpython
+    importlib-metadata
+    toml
+    typer
+  ];
+
+  meta = with lib; {
+    homepage = "https://cruft.github.io/cruft/";
+    description = "A command-line utility that updates projects using cookiecutter templates";
+    license = licenses.mit;
+    maintainers = with maintainers; [ avh4 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faa6d3e35a8c..65447aa44492 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19141,6 +19141,8 @@ with pkgs;
     inherit (llvmPackages_8) llvm libclang;
   };
 
+  cruft = with python3Packages; toPythonApplication cruft;
+
   cscope = callPackage ../development/tools/misc/cscope { };
 
   csmith = callPackage ../development/tools/misc/csmith { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 789abd0da23b..831f7421ca20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2352,6 +2352,8 @@ self: super: with self; {
 
   crownstone-uart = callPackage ../development/python-modules/crownstone-uart { };
 
+  cruft = callPackage ../development/python-modules/cruft { };
+
   cryptacular = callPackage ../development/python-modules/cryptacular { };
 
   cryptg = callPackage ../development/python-modules/cryptg { };
