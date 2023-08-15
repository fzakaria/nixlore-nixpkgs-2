From: "Alexis Praga" <alexis.praga@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyaml-env: init at 1.2.1
Date: Tue, 15 Aug 2023 12:32:33 +0000
Message-ID: <249329.patch.227c6f48b8b4@nixpkgs.nixlore.dev>
In-Reply-To: <249329@nixpkgs.nixlore.dev>
References: <249329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249329/commits/227c6f48b8b4c25099da14a0430de4e3f488ab64
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency for multiqc
---
 .../python-modules/pyaml-env/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyaml-env/default.nix

diff --git a/pkgs/development/python-modules/pyaml-env/default.nix b/pkgs/development/python-modules/pyaml-env/default.nix
new file mode 100644
index 000000000000..5e5fdc02a660
--- /dev/null
+++ b/pkgs/development/python-modules/pyaml-env/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, pyaml
+}:
+
+buildPythonPackage rec {
+  pname = "pyaml_env";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash =  "sha256-bV3JjIyC33Q6EywZbnmWMFDJ/rBbCm8l8613dx09lbA=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    pyaml
+  ];
+
+  pythonImportsCheck = [ "pyaml" ];
+
+  meta = with lib; {
+    description = "Python YAML configuration with environment variables parsing";
+    mainProgram = "pyaml_env";
+    homepage = "https://github.com/mkaranasou/pyaml_env";
+    license = licenses.mit;
+    maintainers = with maintainers; [ apraga ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37cc2101cf1e..65e500ba49c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10370,6 +10370,8 @@ self: super: with self; {
 
   pyaml = callPackage ../development/python-modules/pyaml { };
 
+  pyaml-env = callPackage ../development/python-modules/pyaml-env { };
+
   pyannotate = callPackage ../development/python-modules/pyannotate { };
 
   pyannote-audio = callPackage ../development/python-modules/pyannote-audio { };
