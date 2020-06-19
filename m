From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] tensorboardX: init at 2.0
Date: Fri, 19 Jun 2020 07:41:54 +0000
Message-ID: <91083.patch.b2650d0d9c7a@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/b2650d0d9c7a6594f394c1d0aff50bb342282264
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorboardx/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorboardx/default.nix

diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
new file mode 100644
index 000000000000..8d1eca158414
--- /dev/null
+++ b/pkgs/development/python-modules/tensorboardx/default.nix
@@ -0,0 +1,50 @@
+{ lib, pkgs
+, buildPythonPackage
+, fetchFromGitHub
+, crc32c
+, matplotlib
+, numpy
+, protobuf
+, pytest
+, pytorch
+, boto3
+, moto
+, visdom
+, wget
+}:
+
+buildPythonPackage rec {
+  pname = "tensorboardX";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "lanpa";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0qqalq0fhbx0wnd8wdwhyhkkv2brvj9qbk3373vk3wjxbribf5c7";
+  };
+
+  propagatedBuildInputs = [
+    crc32c
+    matplotlib
+    numpy
+    protobuf
+  ];
+
+  checkInputs = [
+    pytest
+    pytorch
+    boto3
+    moto
+    visdom
+    wget
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "tensorboard for pytorch (and chainer, mxnet, numpy, ...)";
+    homepage = "https://tensorboardx.readthedocs.io";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd689982a8b4..6c852e39bdb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6952,6 +6952,8 @@ in {
 
   tensorflow-tensorboard_2 = callPackage ../development/python-modules/tensorflow-tensorboard/2 { };
 
+  tensorboardx = callPackage ../development/python-modules/tensorboardx { };
+
   tensorflow-bin = self.tensorflow-bin_1;
 
   tensorflow-bin_1 = callPackage ../development/python-modules/tensorflow/1/bin.nix {
