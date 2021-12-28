From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-s3-plugin-for-pytorch: init at 0.0.1-38284c8
Date: Tue, 28 Dec 2021 16:50:42 +0000
Message-ID: <152465.patch.835b9f2b5827@nixpkgs.nixlore.dev>
In-Reply-To: <152465@nixpkgs.nixlore.dev>
References: <152465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152465/commits/835b9f2b58277fac67eb96b5ab2d21f2315295e6
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../amazon-s3-plugin-for-pytorch/default.nix  | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/amazon-s3-plugin-for-pytorch/default.nix

diff --git a/pkgs/development/python-modules/amazon-s3-plugin-for-pytorch/default.nix b/pkgs/development/python-modules/amazon-s3-plugin-for-pytorch/default.nix
new file mode 100644
index 000000000000..1a6ce20228ce
--- /dev/null
+++ b/pkgs/development/python-modules/amazon-s3-plugin-for-pytorch/default.nix
@@ -0,0 +1,66 @@
+{ buildPythonPackage
+, aws-sdk-cpp
+, cmake
+, curl
+, fetchFromGitHub
+, lib
+, pybind11
+, pytorch
+, zlib
+}:
+
+let
+  aws-sdk-cpp-s3-transfer = (aws-sdk-cpp.override {
+    apis = ["s3" "transfer"];
+    customMemoryManagement = false;
+  }).overrideAttrs (oldAttrs: {
+
+    # Fixes downstream issue with dependent CMake configuration
+    # See https://github.com/NixOS/nixpkgs/issues/70075#issuecomment-1019328864
+    postPatch = oldAttrs.postPatch + ''
+      substituteInPlace cmake/AWSSDKConfig.cmake \
+        --replace "\''${AWSSDK_DEFAULT_ROOT_DIR}/\''${AWSSDK_INSTALL_INCLUDEDIR}" "\''${AWSSDK_INSTALL_INCLUDEDIR}"
+    '';
+
+});
+in
+buildPythonPackage rec {
+  pname = "amazon-s3-plugin-for-pytorch";
+
+  version = "0.0.1-38284c8"; # No official release published yet
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = pname;
+    rev = "38284c8a5e92be3bbf47b08e8c90d94be0cb79e7";
+    sha256 = "0lww4y3mq854za95hi4y441as4r3h3q0nyrpgj4j6kjk58gijbx9";
+  };
+
+  dontUseCmakeConfigure = true; # Allow setup.py to take care of building _pywrap_s3_io via build_ext
+
+  nativeBuildInputs = [
+    cmake
+    zlib
+  ];
+
+  buildInputs = [
+    aws-sdk-cpp-s3-transfer
+    pybind11
+    curl
+  ];
+
+  propagatedBuildInputs = [
+    pytorch
+  ];
+
+  pythonImportsCheck = [ "awsio.python.lib.io.s3.s3dataset" ];
+
+  doCheck = false; # More or less every test requires a network connection
+
+  meta = with lib; {
+    description = "S3-plugin is a high performance PyTorch dataset library to efficiently access datasets stored in S3 buckets.";
+    homepage = "https://github.com/aws/amazon-s3-plugin-for-pytorch";
+    license = licenses.asl20;
+    maintainers = with maintainers; [];
+  };
+}
