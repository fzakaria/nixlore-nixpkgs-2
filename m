From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] opentelemetry-instrumentation-dbapi: init at 0.39b0
Date: Fri, 09 Jun 2023 16:32:50 +0000
Message-ID: <236877.patch.c0e517cc7625@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/c0e517cc7625dc7bcb40bb6900c3d5ee46fe2951
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-dbapi/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-dbapi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-dbapi/default.nix
new file mode 100644
index 000000000000..bdc6435e7054
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-dbapi/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, opentelemetry-api
+, opentelemetry-instrumentation
+, opentelemetry-semantic-conventions
+, wrapt
+, opentelemetry-test-utils
+}:
+
+buildPythonPackage rec {
+  pname = "instrumentation/opentelemetry-instrumentation-dbapi";
+  version = "0.39b0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-python-contrib";
+    rev = "v${version}";
+    hash = "sha256-MPBOdurEQhA9BPRgVftejjtkvN/zRQEJDjQcS2QW3xc=";
+  };
+  sourceRoot = "source/instrumentation/opentelemetry-instrumentation-dbapi";
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    opentelemetry-api
+    opentelemetry-instrumentation
+    opentelemetry-semantic-conventions
+    wrapt
+  ];
+
+  passthru.optional-dependencies = {
+    test = [
+      opentelemetry-test-utils
+    ];
+  };
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.dbapi" ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
