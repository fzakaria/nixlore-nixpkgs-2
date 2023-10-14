From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] fastapi-socketio
Date: Sat, 14 Oct 2023 00:13:52 +0000
Message-ID: <260968.patch.470b768f3836@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/470b768f38362b6643ba1a8c94281fbca82fa2fc
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fastapi-socketio/default.nix              | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-socketio/default.nix

diff --git a/pkgs/development/python-modules/fastapi-socketio/default.nix b/pkgs/development/python-modules/fastapi-socketio/default.nix
new file mode 100644
index 000000000000..936ff1a3e4aa
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-socketio/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+, fastapi
+, python-socketio
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "fastapi-socketio";
+  version = "0.0.10";
+  format = "pyproject";
+
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IC+bMZ8BAAHL0RFOySoNnrX1ypMW6uX9QaYIjaCBJyc=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    fastapi
+    python-socketio
+  ];
+
+  passthru.optional-dependencies = {
+    test = [
+      pytest
+    ];
+  };
+
+  pythonImportsCheck = [ "fastapi_socketio" ];
+
+  meta = with lib; {
+    description = "Easily integrate socket.io with your FastAPI app";
+    homepage = "https://pypi.org/project/fastapi-socketio/";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d13a5a6648e..cb586622acd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3829,6 +3829,8 @@ self: super: with self; {
 
   fastapi-events = callPackage ../development/python-modules/fastapi-events { };
 
+  fastapi-socketio = callPackage ../development/python-modules/fastapi-socketio { };
+
   fastavro = callPackage ../development/python-modules/fastavro { };
 
   fastbencode = callPackage ../development/python-modules/fastbencode { };
