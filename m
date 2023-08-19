From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.pygitguardian: init at 1.9.0
Date: Sat, 19 Aug 2023 16:48:09 +0000
Message-ID: <250213.patch.5beb8ab767bf@nixpkgs.nixlore.dev>
In-Reply-To: <250213@nixpkgs.nixlore.dev>
References: <250213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250213/commits/5beb8ab767bf479e1afa3dd5d8174e01dbbac073
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygitguardian/default.nix  | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygitguardian/default.nix

diff --git a/pkgs/development/python-modules/pygitguardian/default.nix b/pkgs/development/python-modules/pygitguardian/default.nix
new file mode 100644
index 000000000000..9eff24633034
--- /dev/null
+++ b/pkgs/development/python-modules/pygitguardian/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, marshmallow
+, marshmallow-dataclass
+, pytestCheckHook
+, pythonOlder
+, requests
+, responses
+, setuptools
+, typing-extensions
+, vcrpy
+}:
+
+buildPythonPackage rec {
+  pname = "pygitguardian";
+  version = "1.9.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "GitGuardian";
+    repo = "py-gitguardian";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-lDs2H5GUf3fhTSX+20dD0FNW2oirkgQQk5t7GKSnKe4=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    marshmallow
+    marshmallow-dataclass
+    requests
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    vcrpy
+    responses
+  ];
+
+  pythonImportsCheck = [
+    "pygitguardian"
+  ];
+
+  disabledTests = [
+    # Tests require an API key
+    "test_health_check"
+    "test_multi_content_scan"
+    "test_content_scan_exceptions"
+    "test_multi_content_exceptions"
+    "test_content_scan"
+    "test_extra_headers"
+    "test_multiscan_parameters"
+    "test_quota_overview"
+    "test_versions_from_headers"
+    "test_create_honeytoken"
+    "test_create_jwt"
+  ];
+
+  meta = with lib; {
+    description = "Library to access the GitGuardian API";
+    homepage = "https://github.com/GitGuardian/py-gitguardian";
+    changelog = "https://github.com/GitGuardian/py-gitguardian/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5514d43ef5e4..1ac473815c2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9032,6 +9032,8 @@ self: super: with self; {
 
   pygit2 = callPackage ../development/python-modules/pygit2 { };
 
+  pygitguardian = callPackage ../development/python-modules/pygitguardian { };
+
   pygithub = callPackage ../development/python-modules/pygithub { };
 
   pyglet = callPackage ../development/python-modules/pyglet { };
