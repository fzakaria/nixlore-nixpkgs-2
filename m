From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mediapipe: init at 0.10.5
Date: Sun, 02 Jan 2022 20:38:23 +0000
Message-ID: <153255.patch.1386ad352dc7@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255/commits/1386ad352dc7658bf6aac51abf5f3a30bdef74d0
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mediapipe-bin/default.nix  | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/mediapipe-bin/default.nix

diff --git a/pkgs/development/python-modules/mediapipe-bin/default.nix b/pkgs/development/python-modules/mediapipe-bin/default.nix
new file mode 100644
index 000000000000..5600484f83aa
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe-bin/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, ffmpeg
+, opencv4
+, numpy
+, cycler
+, fonttools
+, kiwisolver
+, matplotlib
+, pillow
+, protobuf
+, absl-py
+, pythonOlder
+, pythonAtLeast
+, python
+}:
+let
+  abi = "cp310";
+in
+buildPythonPackage rec{
+  pname = "mediapipe-bin";
+  version = "0.10.5";
+  #Wheel has been compiled specifically for cython 3.10
+  disabled = pythonOlder "3.10" || pythonAtLeast "3.11" || python.implementation != "cpython";
+
+  src = fetchPypi {
+    inherit version format abi;
+    pname = "mediapipe";
+    dist = abi;
+    python = abi;
+    platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
+    hash = "sha256-lBD8mgs00e3QC1/23fVP1JZIUn+n6G25+BdELEwIDV0=";
+  };
+
+  format = "wheel";
+  # otherwise opencv-contrib-python (aka opencv) will be missed
+  #yes, this does mean that every dependency requires the below line
+  pipInstallFlags = [ "--no-deps" ];
+  propagatedBuildInputs = [
+    ffmpeg
+    opencv4
+    numpy
+    cycler
+    fonttools
+    kiwisolver
+    matplotlib
+    pillow
+    protobuf
+    absl-py
+  ];
+
+  meta = with lib;{
+    homepage = "https://github.com/google/mediapipe";
+    license = licenses.asl20;
+    description = "MediaPipe is the simplest way for researchers and developers to build world-class ML solutions";
+    mantainers = with mantainers;[ pasqui023 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5bc4ada81896..7df2d7214704 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7315,6 +7315,8 @@ self: super: with self; {
 
   mediafire-dl = callPackage ../development/python-modules/mediafire-dl { };
 
+  mediapipe-bin =  ../development/python-modules/mediapipe-bin { };
+
   mediapy = callPackage ../development/python-modules/mediapy { };
 
   medpy = callPackage ../development/python-modules/medpy { };
