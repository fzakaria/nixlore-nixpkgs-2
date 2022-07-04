From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.dvc-data: init at 0.0.18
Date: Mon, 04 Jul 2022 16:08:22 +0000
Message-ID: <180137.patch.29a77fc1ad99@nixpkgs.nixlore.dev>
In-Reply-To: <180137@nixpkgs.nixlore.dev>
References: <180137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180137/commits/29a77fc1ad992a9b23436ea2be155dadbc1f7eed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dvc-data/default.nix       | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/dvc-data/default.nix

diff --git a/pkgs/development/python-modules/dvc-data/default.nix b/pkgs/development/python-modules/dvc-data/default.nix
new file mode 100644
index 000000000000..676eea8b3cd4
--- /dev/null
+++ b/pkgs/development/python-modules/dvc-data/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, buildPythonPackage
+, dictdiffer
+, diskcache
+, dvc-objects
+, fetchFromGitHub
+, funcy
+, nanotime
+, pygtrie
+, pythonOlder
+, shortuuid
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "dvc-data";
+  version = "0.0.18";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "iterative";
+    repo = pname;
+    rev = version;
+    hash = "sha256-jS+96LjHJyhkCREjMhhlWOlvRBhjiKmfNtEcBVS+YCU=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    dictdiffer
+    diskcache
+    dvc-objects
+    funcy
+    nanotime
+    pygtrie
+    shortuuid
+  ];
+
+  # Tests depend on upath which is unmaintained and only available as wheel
+  doCheck = false;
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "dvc-objects==" "dvc-objects>="
+  '';
+
+  pythonImportsCheck = [
+    "dvc_data"
+  ];
+
+  meta = with lib; {
+    description = "DVC's data management subsystem";
+    homepage = "https://github.com/iterative/dvc-data";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ee65de692c3..0006a47025ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2647,6 +2647,8 @@ in {
 
   durus = callPackage ../development/python-modules/durus {  };
 
+  dvc-data = callPackage ../development/python-modules/dvc-data {  };
+
   dvc-objects = callPackage ../development/python-modules/dvc-objects {  };
 
   dvc-render = callPackage ../development/python-modules/dvc-render {  };
