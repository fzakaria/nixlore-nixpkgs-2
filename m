From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python310Packages.dvc-objects: init at 0.0.18
Date: Mon, 04 Jul 2022 16:08:21 +0000
Message-ID: <180137.patch.d9d731345e3c@nixpkgs.nixlore.dev>
In-Reply-To: <180137@nixpkgs.nixlore.dev>
References: <180137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180137/commits/d9d731345e3c5480fa8e1b620968bcfd4b858a3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dvc-objects/default.nix    | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/dvc-objects/default.nix

diff --git a/pkgs/development/python-modules/dvc-objects/default.nix b/pkgs/development/python-modules/dvc-objects/default.nix
new file mode 100644
index 000000000000..8674bc87648e
--- /dev/null
+++ b/pkgs/development/python-modules/dvc-objects/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flatten-dict
+, fsspec
+, funcy
+, pygtrie
+, pytest-mock
+, pytestCheckHook
+, pythonOlder
+, setuptools-scm
+, shortuuid
+, tqdm
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "dvc-objects";
+  version = "0.0.18";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "iterative";
+    repo = pname;
+    rev = version;
+    hash = "sha256-mkL+E+PQqm+L7ejccJ0FFpXmIsi26KzfBnzlSuaC3ds=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    flatten-dict
+    fsspec
+    funcy
+    pygtrie
+    shortuuid
+    tqdm
+    typing-extensions
+  ];
+
+  checkInputs = [
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "dvc_objects"
+  ];
+
+  meta = with lib; {
+    description = "Library for DVC objects";
+    homepage = "https://github.com/iterative/dvc-objects";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9108ea2819af..5ee65de692c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2647,10 +2647,12 @@ in {
 
   durus = callPackage ../development/python-modules/durus {  };
 
-  dvclive = callPackage ../development/python-modules/dvclive {  };
+  dvc-objects = callPackage ../development/python-modules/dvc-objects {  };
 
   dvc-render = callPackage ../development/python-modules/dvc-render {  };
 
+  dvclive = callPackage ../development/python-modules/dvclive {  };
+
   dwdwfsapi = callPackage ../development/python-modules/dwdwfsapi { };
 
   dyn = callPackage ../development/python-modules/dyn { };
