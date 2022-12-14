From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.pytest-postgresql: init at 4.1.1
Date: Wed, 14 Dec 2022 12:29:06 +0000
Message-ID: <206074.patch.06c2eb44cb6d@nixpkgs.nixlore.dev>
In-Reply-To: <206074@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074/commits/06c2eb44cb6deca9d9aca938891786708947d1c8
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-postgresql/default.nix             | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-postgresql/default.nix

diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
new file mode 100644
index 000000000000..f3065a649e52
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-postgresql/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytest,
+  port-for,
+  mirakuru,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-xdist,
+  psycopg,
+  postgresql,
+  glibcLocales,
+}:
+buildPythonPackage rec {
+  pname = "pytest-postgresql";
+  version = "4.1.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "ClearcodeHQ";
+    repo = "pytest-postgresql";
+    rev = "v${version}";
+    hash = "sha256-ckwab7q5moPJRpx8+C7cx6exBneYwfk5XTbj3vgMhPE=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    pytest
+    port-for
+    mirakuru
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-cov
+    pytest-xdist
+    psycopg
+    postgresql
+    glibcLocales
+  ];
+
+  pytestFlagsArray = [
+    "--postgresql-exec=${postgresql}/bin/pg_ctl"
+    "--ignore=tests/docker/test_nooproc_docker.py"
+    "--ignore=tests/test_template_database.py"
+  ];
+
+  pythonImportsCheck = [
+    "pytest_postgresql"
+    "pytest_postgresql.factories"
+  ];
+
+  meta = with lib; {
+    description = "PostgreSQL fixtures and fixture factories for pytest";
+    homepage = https://github.com/ClearcodeHQ/pytest-postgresql;
+    license = licenses.lgpl3Only;
+    maintainers = [maintainers.apeschar];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c200eff4a67..39faffc2dd5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8913,6 +8913,8 @@ self: super: with self; {
 
   pytest-plt = callPackage ../development/python-modules/pytest-plt { };
 
+  pytest-postgresql = callPackage ../development/python-modules/pytest-postgresql { };
+
   pytest-pylint = callPackage ../development/python-modules/pytest-pylint { };
 
   pytest-qt = callPackage ../development/python-modules/pytest-qt { };
