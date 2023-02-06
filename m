From: "Varun Madiath" <git@madiathv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Pacakges.dynaconf: init at 3.1.11
Date: Mon, 06 Feb 2023 02:35:59 +0000
Message-ID: <214863.patch.82e09adcaa98@nixpkgs.nixlore.dev>
In-Reply-To: <214863@nixpkgs.nixlore.dev>
References: <214863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214863/commits/82e09adcaa983e6ced9d1c505ec5408bfb605db0
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dynaconf/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/dynaconf/default.nix

diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
new file mode 100644
index 000000000000..7f83390be396
--- /dev/null
+++ b/pkgs/development/python-modules/dynaconf/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  pythonOlder,
+  pytestCheckHook,
+  setuptools,
+  flask,
+  django,
+  iniSupport ? false,
+  configobj,
+  redisSupport ? false,
+  redis,
+  vaultSupport ? false,
+  hvac,
+}:
+buildPythonPackage rec {
+  pname = "dynaconf";
+  version = "3.1.11";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-2c+1D9SnGlQ/0jhF1PWFtiC2/22dPMGCXGFPeyCXyzk=";
+  };
+
+  propagatedBuildInputs =
+    [setuptools]
+    ++ lib.optional iniSupport configobj
+    ++ lib.optional redisSupport redis
+    ++ lib.optional vaultSupport hvac;
+
+  nativeCheckInputs = [pytestCheckHook configobj flask django];
+
+  disabledTestPaths = ["tests/test_redis.py" "tests/test_vault.py"];
+
+  pythonImportsCheck = [
+    "dynaconf"
+  ];
+
+  meta = with lib; {
+    description = "The dynamic configurator for your Python Project";
+    homepage = "https://github.com/dynaconf/dynaconf";
+    license = licenses.mit;
+    maintainers = with maintainers; [vamega];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e5b86786e154..6217aa355394 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2896,6 +2896,8 @@ self: super: with self; {
 
   dyn = callPackage ../development/python-modules/dyn { };
 
+  dynaconf = callPackage ../development/python-modules/dynaconf { };
+
   dynalite-devices = callPackage ../development/python-modules/dynalite-devices { };
 
   dynd = callPackage ../development/python-modules/dynd { };
