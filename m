From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.podman: init at 4.5.0
Date: Wed, 14 Jun 2023 17:49:22 +0000
Message-ID: <237799.patch.d5c67fcb3a7b@nixpkgs.nixlore.dev>
In-Reply-To: <237799@nixpkgs.nixlore.dev>
References: <237799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237799/commits/d5c67fcb3a7bf4d81c1466838a6e39a8aafbc419
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/podman/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/podman/default.nix

diff --git a/pkgs/development/python-modules/podman/default.nix b/pkgs/development/python-modules/podman/default.nix
new file mode 100644
index 000000000000..8f8d45a2fb9d
--- /dev/null
+++ b/pkgs/development/python-modules/podman/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fixtures
+, pytestCheckHook
+, pyxdg
+, requests
+, requests-mock
+, sphinx
+, tomli
+, tox
+, urllib3
+}:
+
+buildPythonPackage rec {
+  pname = "podman-py";
+  version = "4.5.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "podman-py";
+    rev = "v${version}";
+    hash = "sha256-xG5a+l0pAFPe9lv7aOCQE7sAXEEUhyylmpBMIK7ymjw=";
+  };
+
+  propagatedBuildInputs = [
+    pyxdg
+    requests
+    sphinx
+    tomli
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    fixtures
+    pytestCheckHook
+    requests-mock
+    tox
+  ];
+
+  disabledTestPaths = [
+    # Tests require active podman service
+    "podman/tests/integration"
+  ];
+
+  pythonImportsCheck = [
+    "podman"
+  ];
+
+  meta = with lib; {
+    description = "This python package is a library of bindings to use the RESTful API of Podman";
+    homepage = "https://github.com/containers/podman-py";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rhoriguchi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81297e8e43e8..261b897c7e08 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7951,6 +7951,8 @@ self: super: with self; {
 
   podcats = callPackage ../development/python-modules/podcats { };
 
+  podman = callPackage ../development/python-modules/podman { };
+
   poetry-core = callPackage ../development/python-modules/poetry-core { };
 
   poetry-dynamic-versioning = callPackage ../development/python-modules/poetry-dynamic-versioning { };
