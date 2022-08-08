From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ruamel-yaml-conda: init at 0.15.80
Date: Mon, 08 Aug 2022 16:07:07 +0000
Message-ID: <185678.patch.574a207d6938@nixpkgs.nixlore.dev>
In-Reply-To: <185678@nixpkgs.nixlore.dev>
References: <185678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185678/commits/574a207d6938c60d515665d7602410cc3f8dc74a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruamel-yaml-conda/default.nix             | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruamel-yaml-conda/default.nix

diff --git a/pkgs/development/python-modules/ruamel-yaml-conda/default.nix b/pkgs/development/python-modules/ruamel-yaml-conda/default.nix
new file mode 100644
index 000000000000..279d73d70559
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-yaml-conda/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, cython
+, ruamel-base
+, ruamel-yaml
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "ruamel-yaml-conda";
+  version = "0.15.80";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "ruamel_yaml_conda";
+    sha256 = "sha256-0NPzPfxACF5G3mcptkwnknVVBKiZ7xqy5VIz+ILflWY=";
+  };
+
+  nativeBuildInputs = [ cython ];
+
+  propagatedBuildInputs = [
+    ruamel-base
+    ruamel-yaml
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ruamel-yaml-conda" ];
+
+  meta = with lib; {
+    description = ''
+      YAML parser/emitter that supports roundtrip preservation of comments,
+      seq/map flow style, and map key order
+    '';
+    homepage = "https://pypi.org/project/ruamel-yaml-conda";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 497940bfaa33..1931051afa28 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9519,6 +9519,8 @@ in {
 
   ruamel-yaml-clib = callPackage ../development/python-modules/ruamel-yaml-clib { };
 
+  ruamel-yaml-conda = callPackage ../development/python-modules/ruamel-yaml-conda { };
+
   rubymarshal = callPackage ../development/python-modules/rubymarshal { };
 
   ruffus = callPackage ../development/python-modules/ruffus { };
