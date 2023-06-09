From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] opentelemetry-instrumentation-celery: init at 0.39b0
Date: Fri, 09 Jun 2023 16:32:49 +0000
Message-ID: <236877.patch.45adf893dce9@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/45adf893dce9dbfbd4e531ff3d8a8beeef4e1b78
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix
new file mode 100644
index 000000000000..9c90fea2e8c9
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, opentelemetry-api
+, opentelemetry-instrumentation
+, opentelemetry-semantic-conventions
+, celery
+, opentelemetry-instrumentation-celery
+, opentelemetry-test-utils
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "instrumentation/opentelemetry-instrumentation-celery";
+  version = "0.39b0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-python-contrib";
+    rev = "v${version}";
+    hash = "sha256-MPBOdurEQhA9BPRgVftejjtkvN/zRQEJDjQcS2QW3xc=";
+  };
+  sourceRoot = "source/instrumentation/opentelemetry-instrumentation-celery";
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  nativeCheckInputs = [
+    celery
+  ];
+
+  propagatedBuildInputs = [
+    opentelemetry-api
+    opentelemetry-instrumentation
+    opentelemetry-semantic-conventions
+  ];
+
+  passthru.optional-dependencies = {
+    instruments = [
+      celery
+    ];
+    test = [
+      opentelemetry-instrumentation-celery
+      opentelemetry-test-utils
+      pytest
+    ];
+  };
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.celery" ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
