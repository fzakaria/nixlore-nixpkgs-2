From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] opentelemetry-instrumentation-botocore: init at 0.38b0
Date: Sat, 11 Feb 2023 19:25:56 +0000
Message-ID: <215865.patch.e585783ba4da@nixpkgs.nixlore.dev>
In-Reply-To: <215865@nixpkgs.nixlore.dev>
References: <215865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215865/commits/e585783ba4da3fd3b6d2c16330370ac3b83e19d3
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
new file mode 100644
index 000000000000..e402683e3c27
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, opentelemetry-api
+, opentelemetry-instrumentation
+, opentelemetry-semantic-conventions
+, botocore
+, markupsafe
+, moto
+, opentelemetry-instrumentation-botocore
+, opentelemetry-test-utils
+}:
+
+buildPythonPackage rec {
+  pname = "instrumentation/opentelemetry-instrumentation-botocore";
+  version = "0.38b0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-python-contrib";
+    rev = "v${version}";
+    hash = "sha256-j1r1uhssDufBQ28GB1tWA76FGfcJ/qbgPzWpakWVOcM=";
+  };
+  sourceRoot = "source/instrumentation/opentelemetry-instrumentation-botocore";
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  nativeCheckInputs = [
+    botocore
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
+      botocore
+    ];
+    test = [
+      markupsafe
+      moto
+      opentelemetry-instrumentation-botocore
+      opentelemetry-test-utils
+    ];
+  };
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.botocore" ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
