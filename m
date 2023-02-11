From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] opentelemetry-api: init at 1.17.0
Date: Sat, 11 Feb 2023 19:25:51 +0000
Message-ID: <215865.patch.d13b8b3a0ac4@nixpkgs.nixlore.dev>
In-Reply-To: <215865@nixpkgs.nixlore.dev>
References: <215865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215865/commits/d13b8b3a0ac47956407a4b0895d4a031c6b3abc1
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-api/default.nix             | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-api/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
new file mode 100644
index 000000000000..d4e0b16f84bb
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, deprecated
+, importlib-metadata
+, setuptools
+, pythonRelaxDepsHook
+}:
+
+buildPythonPackage rec {
+  pname = "opentelemetry-api";
+  version = "1.17.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-python";
+    rev = "v${version}";
+    hash = "sha256-vYbkdDcmekT7hhFb/ivp5/0QakHd0DzMRLZEIjVgXkE=";
+  };
+  sourceRoot = "source/opentelemetry-api";
+
+  nativeBuildInputs = [
+    hatchling
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    deprecated
+    importlib-metadata
+    setuptools
+  ];
+
+  pythonRelaxDeps = [ "importlib-metadata" ];
+  pythonImportsCheck = [ "opentelemetry" ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
