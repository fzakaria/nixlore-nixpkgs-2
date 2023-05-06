From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.openapi-python-client-integration-tests: init at 0.0.1
Date: Sat, 06 May 2023 17:22:33 +0000
Message-ID: <230370.patch.5f85e6d1cb8a@nixpkgs.nixlore.dev>
In-Reply-To: <230370@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370/commits/5f85e6d1cb8aee7aa84d97074e3bc3123c9a89cd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/openapi-python-client-integration-tests/default.nix

diff --git a/pkgs/development/python-modules/openapi-python-client-integration-tests/default.nix b/pkgs/development/python-modules/openapi-python-client-integration-tests/default.nix
new file mode 100644
index 000000000000..31794018cc05
--- /dev/null
+++ b/pkgs/development/python-modules/openapi-python-client-integration-tests/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  attrs,
+  httpx,
+  poetry-core,
+  python-dateutil,
+}:
+
+buildPythonPackage rec {
+  pname = "openapi-python-client-integration-tests";
+  version = "0.14.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "openapi-generators";
+    repo = "openapi-python-client";
+    rev = "v${version}";
+    hash = "sha256-Etw0Iz5aAdu/K+WSmue9ux8qi0f/YKgZgVhqCbGVxE0=";
+  };
+
+  sourceRoot = "source/integration-tests";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    attrs
+    httpx
+    python-dateutil
+  ];
+
+  meta = {
+    changelog = "https://github.com/openapi-generators/openapi-python-client/blob/${src.rev}/CHANGELOG.md";
+    description = "Integration Tests subpackage of OpenAPI Python Client";
+    homepage = "https://github.com/openapi-generators/openapi-python-client";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe6a7cd6e308..0f44c40db5f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7400,6 +7400,8 @@ self: super: with self; {
 
   openapi-core = callPackage ../development/python-modules/openapi-core { };
 
+  openapi-python-client-integration-tests = callPackage ../development/python-modules/openapi-python-client-integration-tests { };
+
   overly = callPackage ../development/python-modules/overly { };
 
   overpy = callPackage ../development/python-modules/overpy { };
