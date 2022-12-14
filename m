From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.pytest-redis: init at 2.4.0
Date: Wed, 14 Dec 2022 12:29:07 +0000
Message-ID: <206074.patch.99752a7e403a@nixpkgs.nixlore.dev>
In-Reply-To: <206074@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074/commits/99752a7e403a70d8872a3b6ba30d139c8cc99345
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-redis/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-redis/default.nix

diff --git a/pkgs/development/python-modules/pytest-redis/default.nix b/pkgs/development/python-modules/pytest-redis/default.nix
new file mode 100644
index 000000000000..43b06acb3ce6
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-redis/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytest,
+  port-for,
+  mirakuru,
+  redis,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-xdist,
+  mock,
+  pkgs,
+}:
+buildPythonPackage rec {
+  pname = "pytest-redis";
+  version = "2.4.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "ClearcodeHQ";
+    repo = "pytest-redis";
+    rev = "v${version}";
+    hash = "sha256-0sYY7DMBFNosnJ6EEA06tCE2LKk8F8ER2rLLYIUxn8I=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    pytest
+    port-for
+    mirakuru
+    redis
+  ];
+
+  checkInputs = [pytestCheckHook pytest-cov pytest-xdist mock];
+
+  pytestFlagsArray = [
+    "--redis-exec=${pkgs.redis}/bin/redis-server"
+    "--basetemp=$(mktemp -d)"
+    "-k 'not test_second_redis'"
+  ];
+
+  pythonImportsCheck = [
+    "pytest_redis"
+    "pytest_redis.factories"
+  ];
+
+  meta = with lib; {
+    description = "Redis fixtures and fixture factories for pytest";
+    homepage = https://github.com/ClearcodeHQ/pytest-redis;
+    license = licenses.lgpl3Only;
+    maintainers = [maintainers.apeschar];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39faffc2dd5a..a180a0b6bad2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8931,6 +8931,8 @@ self: super: with self; {
 
   pytest-random-order = callPackage ../development/python-modules/pytest-random-order { };
 
+  pytest-redis = callPackage ../development/python-modules/pytest-redis { };
+
   pytest-regressions = callPackage ../development/python-modules/pytest-regressions { };
 
   pytest-relaxed = callPackage ../development/python-modules/pytest-relaxed { };
