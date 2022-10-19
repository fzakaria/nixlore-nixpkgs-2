From: "Ran Xiao" <ben.xiao@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] add mediapipe
Date: Wed, 19 Oct 2022 06:07:29 +0000
Message-ID: <196708.patch.82f503a8b5ad@nixpkgs.nixlore.dev>
In-Reply-To: <196708@nixpkgs.nixlore.dev>
References: <196708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196708/commits/82f503a8b5ad966534ffbf8c9346b0778bc1bcc6
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mediapipe/binary-hashes.nix               |  9 +++
 .../python-modules/mediapipe/default.nix      | 71 +++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/mediapipe/binary-hashes.nix
 create mode 100644 pkgs/development/python-modules/mediapipe/default.nix

diff --git a/pkgs/development/python-modules/mediapipe/binary-hashes.nix b/pkgs/development/python-modules/mediapipe/binary-hashes.nix
new file mode 100644
index 000000000000..4cff7274b558
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/binary-hashes.nix
@@ -0,0 +1,9 @@
+{
+  cp39 = {
+    sha256 = "654a157d3e1fa314646ad9531469668282b2c367f0cce931b96edb5164f23ddb";
+  };
+  
+  cp310 = {
+    sha256 = "4a9622deabc54ebf259f5f958789c7e92a38d01938ae0dd01de017c4eb799580";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
new file mode 100644
index 000000000000..f85f966cf25a
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/default.nix
@@ -0,0 +1,71 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python3
+, pythonOlder
+, pythonAtLeast
+, gtk2
+, pythonRelaxDepsHook
+, autoPatchelfHook
+}:
+let
+  pname = "mediapipe";
+  version = "0.8.11";
+  python =
+    let
+      packageOverrides = self:
+        super: {
+          opencv4 = super.opencv4.override {
+            enableGtk2 = true;
+            gtk2 = gtk2;
+            enableFfmpeg = true; #here is how to add ffmpeg and other compilation flags
+          };
+        };
+    in
+    python3.override { inherit packageOverrides; self = python; };
+
+in
+
+buildPythonPackage rec {
+  
+  inherit pname version;
+  disabled = pythonOlder "3.8" || pythonAtLeast "3.11";
+  format = "wheel";
+  doCheck = false;
+
+  src = let
+      pyShortVersion = "cp${builtins.replaceStrings ["."] [""] python.pythonVersion}";
+      binary-hash = (import ./binary-hashes.nix)."${pyShortVersion}";
+    in
+    fetchPypi ({
+      inherit pname version format;
+      dist = pyShortVersion;
+      python = pyShortVersion;
+      abi = pyShortVersion;
+      platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
+    } // binary-hash);
+
+  nativeBuildInputs = [ pythonRelaxDepsHook autoPatchelfHook ];
+
+  pythonRemoveDeps = [ "opencv-contrib-python" ];
+  
+  pythonRelaxDeps = ["protobuf"];
+
+  propagatedBuildInputs = with python.pkgs;[
+    opencv4
+    numpy
+    protobuf
+    attrs
+    absl-py
+    matplotlib
+  ];
+
+  pythonImportsCheck = [ "mediapipe" ];
+
+  meta = with lib; {
+    description = "MediaPipe";
+    homepage = "https://github.com/google/mediapipe";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
