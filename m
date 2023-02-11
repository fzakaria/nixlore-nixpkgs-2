From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] opentelemetry-instrumentation-asgi: init at 0.38b0
Date: Sat, 11 Feb 2023 19:25:55 +0000
Message-ID: <215865.patch.253bebdca5a0@nixpkgs.nixlore.dev>
In-Reply-To: <215865@nixpkgs.nixlore.dev>
References: <215865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215865/commits/253bebdca5a0bf9ccb1b1e7afc1c65bf65323c97
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
new file mode 100644
index 000000000000..1d591043e8a7
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, asgiref
+, opentelemetry-api
+, opentelemetry-instrumentation
+, opentelemetry-semantic-conventions
+, opentelemetry-util-http
+, opentelemetry-instrumentation-asgi
+, opentelemetry-test-utils
+}:
+
+buildPythonPackage rec {
+  pname = "instrumentation/opentelemetry-instrumentation-asgi";
+  version = "0.38b0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-python-contrib";
+    rev = "v${version}";
+    hash = "sha256-j1r1uhssDufBQ28GB1tWA76FGfcJ/qbgPzWpakWVOcM=";
+  };
+  sourceRoot = "source/instrumentation/opentelemetry-instrumentation-asgi";
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    asgiref
+    opentelemetry-api
+    opentelemetry-instrumentation
+    opentelemetry-semantic-conventions
+    opentelemetry-util-http
+  ];
+
+  passthru.optional-dependencies = {
+    instruments = [
+      asgiref
+    ];
+    test = [
+      opentelemetry-instrumentation-asgi
+      opentelemetry-test-utils
+    ];
+  };
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.asgi" ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
