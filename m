From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.typedload: init at 2.22
Date: Sat, 22 Oct 2022 23:02:12 +0000
Message-ID: <197288.patch.321a2016bd71@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/321a2016bd71826ee07f8f164c643926d2610a6f
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typedload/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/typedload/default.nix

diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
new file mode 100644
index 000000000000..067ca0c7e025
--- /dev/null
+++ b/pkgs/development/python-modules/typedload/default.nix
@@ -0,0 +1,32 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, setuptools
+}:
+
+let
+  typedload = buildPythonPackage rec {
+    pname = "typedload";
+    version = "2.22";
+    format = "pyproject";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "k1mhAbdwmySxDDqvoxSP9A0VCxtJ+PFGs0m9QDQwywY=";
+    };
+
+    meta = with lib; {
+      homepage = "https://ltworf.github.io/typedload/";
+      description = "Load and dump json-like data into typed data structures";
+      license = licenses.gpl3;
+      maintainers = with maintainers; [ ppentchev ];
+    };
+
+    propagatedBuildInputs = [
+      setuptools
+    ];
+
+    pythonImportsCheck = [ "typedload" ];
+  };
+in
+typedload
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef46907fa75c..9969782ab9f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12330,6 +12330,8 @@ self: super: with self; {
 
   typed-settings = callPackage ../development/python-modules/typed-settings { };
 
+  typedload = callPackage ../development/python-modules/typedload { };
+
   typeguard = callPackage ../development/python-modules/typeguard { };
 
   typepy = callPackage ../development/python-modules/typepy { };
