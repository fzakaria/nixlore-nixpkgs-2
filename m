From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentelemetry-cpp: Init at 1.6.1
Date: Tue, 27 Sep 2022 09:55:34 +0000
Message-ID: <193160.patch.3250c010deb5@nixpkgs.nixlore.dev>
In-Reply-To: <193160@nixpkgs.nixlore.dev>
References: <193160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193160/commits/3250c010deb505514e176f61f1eac03faed2caa2
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/opentelemetry-cpp/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/opentelemetry-cpp/default.nix

diff --git a/pkgs/development/libraries/opentelemetry-cpp/default.nix b/pkgs/development/libraries/opentelemetry-cpp/default.nix
new file mode 100644
index 000000000000..ef56db4da244
--- /dev/null
+++ b/pkgs/development/libraries/opentelemetry-cpp/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, lib, fetchFromGitHub, cmake, protobuf, grpc, pkg-config, openssl }: let
+
+  proto = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-proto";
+    rev = "v0.19.0";
+    sha256 = "sha256-QWjGY0yW1XcrnvwWJ3QPr/8NJgoyQV5gFIn/ZI1dTaQ=";
+    # needed for detection by cmake
+    postFetch = ''
+      touch $out/.git
+    '';
+  };
+
+in stdenv.mkDerivation rec {
+  pname = "opentelemetry-cpp";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-cpp";
+    rev = "v${version}";
+    hash = "sha256-Jc3dZxr570exw5gvUX98PQzrxoTes1F0OCaQ9JCzx4c=";
+  };
+
+  prePatch = ''
+    rmdir third_party/opentelemetry-proto
+    ln -s ${proto} third_party/opentelemetry-proto
+  '';
+
+  nativeBuildInputs = [ cmake protobuf pkg-config ];
+  buildInputs = [ protobuf grpc openssl ];
+
+  cmakeFlags = [
+    "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
+    "-DWITH_OTLP=ON"
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  meta = {
+    description = "The OpenTelemetry C++ Client";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ das_j ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d1d7a0cabe6..459edf92de79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21176,6 +21176,8 @@ with pkgs;
 
   openstackclient = with python3Packages; toPythonApplication python-openstackclient;
 
+  opentelemetry-cpp = callPackage ../development/libraries/opentelemetry-cpp { };
+
   openvdb = callPackage ../development/libraries/openvdb {};
 
   inherit (callPackages ../development/libraries/libressl { })
