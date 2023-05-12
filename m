From: "Tomas Kala" <tomas.kala@blindspot.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc-interceptor: init at 0.15.1
Date: Fri, 12 May 2023 12:04:21 +0000
Message-ID: <231464.patch.b93cf7fc8a9b@nixpkgs.nixlore.dev>
In-Reply-To: <231464@nixpkgs.nixlore.dev>
References: <231464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231464/commits/b93cf7fc8a9bbc6af4395e71f70bc14487279916
X-GitHub-Login: tomaskala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grpc-interceptor/default.nix              | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/grpc-interceptor/default.nix

diff --git a/pkgs/development/python-modules/grpc-interceptor/default.nix b/pkgs/development/python-modules/grpc-interceptor/default.nix
new file mode 100644
index 000000000000..4aa8ffd4fe16
--- /dev/null
+++ b/pkgs/development/python-modules/grpc-interceptor/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, poetry-core
+, grpcio
+, protobuf
+, pytest-asyncio
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "grpc-interceptor";
+  version = "0.15.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "d5h-foss";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "md7pwlahF5kiaydLATdW7Yde8iVVcBEjCIGP5qRLwXw=";
+  };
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
+    grpcio
+    protobuf
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "grpc_interceptor"
+  ];
+
+  meta = with lib; {
+    description = "Simplified gRPC interceptors";
+    homepage = "https://github.com/d5h-foss/grpc-interceptor";
+    changelog = "https://github.com/d5h-foss/grpc-interceptor/releases/tag/v${version}";
+    longDescription = ''
+      Simplified Python gRPC interceptors.
+
+      The Python gRPC package provides service interceptors, but they're a bit
+      hard to use because of their flexibility. The gRPC interceptors don't
+      have direct access to the request and response objects, or the service
+      context. Access to these are often desired, to be able to log data in the
+      request or response, or set status codes on the context.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ tomaskala ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e451dbd0b58e..45227e54a7da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4324,6 +4324,8 @@ self: super: with self; {
 
   grpc-google-iam-v1 = callPackage ../development/python-modules/grpc-google-iam-v1 { };
 
+  grpc-interceptor = callPackage ../development/python-modules/grpc-interceptor { };
+
   grpcio = callPackage ../development/python-modules/grpcio { };
 
   grpcio-gcp = callPackage ../development/python-modules/grpcio-gcp { };
