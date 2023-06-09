From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] opentelemetry-instrumentation-aiohttp-client: init at 0.39b0
Date: Fri, 09 Jun 2023 16:32:47 +0000
Message-ID: <236877.patch.313117b728f5@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/313117b728f5b91657de13127a70fa80838995f1
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
new file mode 100644
index 000000000000..d56e78ca647c
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, opentelemetry-api
+, opentelemetry-instrumentation
+, opentelemetry-semantic-conventions
+, opentelemetry-util-http
+, wrapt
+, aiohttp
+, opentelemetry-instrumentation-aiohttp-client
+}:
+
+buildPythonPackage rec {
+  pname = "instrumentation/opentelemetry-instrumentation-aiohttp-client";
+  version = "0.39b0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-python-contrib";
+    rev = "v${version}";
+    hash = "sha256-MPBOdurEQhA9BPRgVftejjtkvN/zRQEJDjQcS2QW3xc=";
+  };
+  sourceRoot = "source/instrumentation/opentelemetry-instrumentation-aiohttp-client";
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  nativeCheckInputs = [
+    aiohttp
+  ];
+
+  propagatedBuildInputs = [
+    opentelemetry-api
+    opentelemetry-instrumentation
+    opentelemetry-semantic-conventions
+    opentelemetry-util-http
+    wrapt
+  ];
+
+  passthru.optional-dependencies = {
+    instruments = [
+      aiohttp
+    ];
+    test = [
+      opentelemetry-instrumentation-aiohttp-client
+    ];
+  };
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.aiohttp_client" ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
