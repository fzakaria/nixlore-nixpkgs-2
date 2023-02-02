From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python310Packages.jaraco-email: init at 3.1.0
Date: Thu, 02 Feb 2023 04:26:38 +0000
Message-ID: <214108.patch.aa2112a7f1fd@nixpkgs.nixlore.dev>
In-Reply-To: <214108@nixpkgs.nixlore.dev>
References: <214108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214108/commits/aa2112a7f1fdd0e109748097ffba1acae28f24f4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaraco-email/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/jaraco-email/default.nix

diff --git a/pkgs/development/python-modules/jaraco-email/default.nix b/pkgs/development/python-modules/jaraco-email/default.nix
new file mode 100644
index 000000000000..b99eff746f47
--- /dev/null
+++ b/pkgs/development/python-modules/jaraco-email/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, setuptools-scm
+, jaraco_text
+, jaraco_collections
+, keyring
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "jaraco-email";
+  version = "3.1.0";
+
+  disabled = pythonOlder "3.7";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "jaraco";
+    repo = "jaraco.email";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MR/SX5jmZvEMULgvQbh0JBZjIosNCPWl1wvEoJbdw4Y=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  propagatedBuildInputs = [
+    jaraco_text
+    jaraco_collections
+    keyring
+  ];
+
+  pythonImportsCheck = [ "jaraco.email" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/jaraco/jaraco.email/blob/${src.rev}/CHANGES.rst";
+    description = "E-mail facilities by jaraco";
+    homepage = "https://github.com/jaraco/jaraco.email";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22be0e013bbc..4fcaaae23b68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4792,6 +4792,8 @@ self: super: with self; {
 
   jaraco_collections = callPackage ../development/python-modules/jaraco_collections { };
 
+  jaraco-email = callPackage ../development/python-modules/jaraco-email { };
+
   jaraco-context = callPackage ../development/python-modules/jaraco-context { };
 
   jaraco_functools = callPackage ../development/python-modules/jaraco_functools { };
