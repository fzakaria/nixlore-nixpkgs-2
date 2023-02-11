From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] opentelemetry-exporter-otlp-proto-http: init at 1.17.0
Date: Sat, 11 Feb 2023 19:25:53 +0000
Message-ID: <215865.patch.3b5f0c869b56@nixpkgs.nixlore.dev>
In-Reply-To: <215865@nixpkgs.nixlore.dev>
References: <215865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215865/commits/3b5f0c869b5635872f5d9615483abb266b588305
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix
new file mode 100644
index 000000000000..27c30de90bbf
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-http/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, backoff
+, googleapis-common-protos
+, opentelemetry-api
+, opentelemetry-proto
+, opentelemetry-sdk
+, requests
+, responses
+}:
+
+buildPythonPackage rec {
+  pname = "exporter/opentelemetry-exporter-otlp-proto-http";
+  version = "1.17.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-python";
+    rev = "v${version}";
+    hash = "sha256-vYbkdDcmekT7hhFb/ivp5/0QakHd0DzMRLZEIjVgXkE=";
+  };
+  sourceRoot = "source/exporter/opentelemetry-exporter-otlp-proto-http";
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    backoff
+    googleapis-common-protos
+    opentelemetry-api
+    opentelemetry-proto
+    opentelemetry-sdk
+    requests
+  ];
+
+  passthru.optional-dependencies = {
+    test = [
+      responses
+    ];
+  };
+
+  pythonImportsCheck = [ "opentelemetry.exporter.otlp.proto.http" ];
+
+  meta = with lib; {
+    description = "OpenTelemetry Python API and SDK";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
