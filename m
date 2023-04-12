From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.mediapipe: init at 0.9.2.1
Date: Wed, 12 Apr 2023 15:00:49 +0000
Message-ID: <225901.patch.a6255246bef2@nixpkgs.nixlore.dev>
In-Reply-To: <225901@nixpkgs.nixlore.dev>
References: <225901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225901/commits/a6255246bef2e5cab106390ecee5cef476c7483c
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django/default.nix         |  0
 .../python-modules/mediapipe/default.nix      | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/django/default.nix
 create mode 100644 pkgs/development/python-modules/mediapipe/default.nix

diff --git a/pkgs/development/python-modules/django/default.nix b/pkgs/development/python-modules/django/default.nix
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
new file mode 100644
index 000000000000..6edfe1445f27
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, absl-py
+, attrs
+, autoPatchelfHook
+, buildPythonPackage
+, fetchPypi
+, fetchurl
+, flatbuffers
+, gtk2
+, matplotlib
+, numpy
+, opencv4
+, protobuf
+, python
+, pythonAtLeast
+, pythonOlder
+, pythonRelaxDepsHook
+}:
+
+buildPythonPackage rec {
+  pname = "mediapipe";
+  version = "0.9.2.1";
+  disabled = pythonOlder "3.8" || pythonAtLeast "3.11";
+  format = "wheel";
+
+  poseHeavy = fetchurl {
+    url = "https://storage.googleapis.com/mediapipe-assets/pose_landmark_heavy.tflite";
+    sha256 = "WeQtcbzUTL26vEGfD/dmhllf0mVBlWa9QAnvcD6o4f4=";
+  };
+
+  src =
+    let
+      pyShortVersion = "cp${builtins.replaceStrings ["."] [""] python.pythonVersion}";
+    in
+    fetchPypi {
+      inherit pname version format;
+      dist = pyShortVersion;
+      python = pyShortVersion;
+      abi = pyShortVersion;
+      platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
+      sha256 = "8LSgTccNA3D+9sBdOGHVgw/chdLAwGWxdhNwLgiRvdE=";
+    };
+
+  nativeBuildInputs = [ pythonRelaxDepsHook autoPatchelfHook ];
+
+  pythonRemoveDeps = [ "opencv-contrib-python" ];
+
+  pythonRelaxDeps = [ "protobuf" ];
+
+  propagatedBuildInputs = [
+    absl-py
+    attrs
+    flatbuffers
+    matplotlib
+    numpy
+    opencv4
+    protobuf
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  postInstall = ''
+    ln -s ${poseHeavy} $out/${python.sitePackages}/mediapipe/modules/pose_landmark/pose_landmark_heavy.tflite
+  '';
+
+  pythonImportsCheck = [ "mediapipe" ];
+
+  meta = with lib; {
+    description = "MediaPipe offers cross-platform, customizable ML solutions for live and streaming media";
+    homepage = "https://mediapipe.dev";
+    changelog = "https://github.com/google/mediapipe/blob/v${version}";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.asl20;
+    maintainers = with maintainers; [ derdennisop ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c62e970ac92a..91763dbd129a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5957,6 +5957,8 @@ self: super: with self; {
 
   mediafile = callPackage ../development/python-modules/mediafile { };
 
+  mediapipe = callPackage ../development/python-modules/mediapipe { };
+
   mediapy = callPackage ../development/python-modules/mediapy { };
 
   meep = callPackage ../development/python-modules/meep { };
