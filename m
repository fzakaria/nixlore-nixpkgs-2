From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pypdt: init at 0.8.0
Date: Sun, 13 Jun 2021 12:06:54 +0000
Message-ID: <126749.patch.1d7de1e87f48@nixpkgs.nixlore.dev>
In-Reply-To: <126749@nixpkgs.nixlore.dev>
References: <126749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126749/commits/1d7de1e87f48f1aa096f6883678ad8e9ed0e0080
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypdt/default.nix          | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypdt/default.nix

diff --git a/pkgs/development/python-modules/pypdt/default.nix b/pkgs/development/python-modules/pypdt/default.nix
new file mode 100644
index 000000000000..5cc550f7e683
--- /dev/null
+++ b/pkgs/development/python-modules/pypdt/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pypdt";
+  version = "0.8.0";
+
+  src = fetchPypi {
+    pname = "PyPDT";
+    inherit version;
+    sha256 = "92dc26389e61f7527e9ca296e58e4d58f979b2fd0a9ce40e9eeccf356c60ac13";
+  };
+
+  doCheck = false; # no tests
+  pythonImportsCheck = [ "pypdt" ];
+
+  meta = with lib; {
+    description = "Python package for high-energy and nuclear physics Particle Data Table and Particle ID code interpretation";
+    homepage = "https://gitlab.com/hepcedar/pypdt";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 20e9481450be..b61e098a322d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6129,6 +6129,8 @@ in {
 
   pypdf2 = callPackage ../development/python-modules/pypdf2 { };
 
+  pypdt = callPackage ../development/python-modules/pypdt { };
+
   pypeg2 = callPackage ../development/python-modules/pypeg2 { };
 
   pyperclip = callPackage ../development/python-modules/pyperclip { };
