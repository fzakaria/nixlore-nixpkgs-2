From: "Luiz Irber" <contact+github@luizirber.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] python3Packages.pyproject-api: init at 1.2.1
Date: Fri, 23 Dec 2022 02:40:14 +0000
Message-ID: <207364.patch.e6d877f974df@nixpkgs.nixlore.dev>
In-Reply-To: <207364@nixpkgs.nixlore.dev>
References: <207364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207364/commits/e6d877f974dfb390e01ffb975260b9535779d1a8
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyproject-api/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyproject-api/default.nix

diff --git a/pkgs/development/python-modules/pyproject-api/default.nix b/pkgs/development/python-modules/pyproject-api/default.nix
new file mode 100644
index 000000000000..76369df33f87
--- /dev/null
+++ b/pkgs/development/python-modules/pyproject-api/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, packaging
+, toml
+, tomli
+, hatchling
+, hatch-vcs
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "pyproject-api";
+  version = "1.2.1";
+  format = "pyproject";
+
+  nativeBuildInputs = [
+    hatchling
+    hatch-vcs
+    toml
+  ] ++ lib.optional (pythonOlder "3.11") tomli;
+
+  doCheck = false;
+  pythonImportsCheck = [
+    "pyproject_api"
+  ];
+
+  src = fetchPypi {
+    pname = "pyproject_api";
+    inherit version;
+    hash = "sha256-CTwEfRks6tyrev1rUBJ2vyzkSt9By5wxMjRRjN3SCBg=";
+  };
+
+  meta = with lib; {
+    description = "API to interact with the python pyproject.toml based projects";
+    homepage = "http://pyproject_api.readthedocs.org/";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 767b79df992e..0e786c2dc8c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6943,6 +6943,8 @@ self: super: with self; {
 
   pyprecice = callPackage ../development/python-modules/pyprecice { };
 
+  pyproject-api = callPackage ../development/python-modules/pyproject-api { };
+
   pypsrp = callPackage ../development/python-modules/pypsrp { };
 
   phpserialize = callPackage ../development/python-modules/phpserialize { };
