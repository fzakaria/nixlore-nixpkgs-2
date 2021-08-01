From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mediapipe: init at 0.8.6
Date: Sun, 01 Aug 2021 03:25:57 +0000
Message-ID: <132275.patch.b287c95e0b50@nixpkgs.nixlore.dev>
In-Reply-To: <132275@nixpkgs.nixlore.dev>
References: <132275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132275/commits/b287c95e0b503c93307b5b169c7504f03a54a328
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mediapipe/default.nix      | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/mediapipe/default.nix

diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
new file mode 100644
index 000000000000..9a785c20409b
--- /dev/null
+++ b/pkgs/development/python-modules/mediapipe/default.nix
@@ -0,0 +1,69 @@
+{ lib, stdenv, buildPythonPackage, fetchPypi, autoPatchelfHook
+, python, isPy38, isPy39, absl-py, attrs, matplotlib, numpy, opencv4, protobuf, six, wheel
+, unzip, zip }:
+
+buildPythonPackage rec {
+  pname = "mediapipe";
+  version = "0.8.6";
+  format = "wheel";
+
+  disabled = !(isPy38 || isPy39);
+
+  pyInterpreterVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+
+  src = fetchPypi ({
+    inherit pname version format;
+    python = pyInterpreterVersion;
+    abi = pyInterpreterVersion;
+  } // {
+    "x86_64-linux"."cp38" = {
+      platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
+      sha256 = "0f79983453mdk16695n5wniqhx29gw7m49r0m4wvzh5glpq39dsz";
+    };
+    "x86_64-linux"."cp39" = {
+      platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
+      sha256 = "00dg3rw2j0n233pk878ncmdz5pvblj702dv3j4p0hvxf1inqwa3n";
+    };
+    "x86_64-darwin"."cp38" = {
+      platform = "macosx_10_15_x86_64";
+      sha256 = "00jhkhna1296y39p7dc3wkmv1v00ay8why7ay5q7drav0z8b7s00";
+    };
+    "x86_64-darwin"."cp39" = {
+      platform = "macosx_10_15_x86_64";
+      sha256 = "08g0m4x32a3k5y6ncpw31zff7axdkpnrziizib4jkqqwd3i41kxg";
+    };
+  }.${stdenv.system}.${pyInterpreterVersion});
+
+  nativeBuildInputs = [ unzip zip autoPatchelfHook ];
+
+  postPatch = ''
+    # Patch out requirement for static opencv so we can substitute it with the nix version
+    METADATA=mediapipe-${version}.dist-info/METADATA
+    unzip $src $METADATA
+    substituteInPlace $METADATA \
+      --replace "Requires-Dist: opencv-contrib-python" ""
+    chmod +w dist/*.whl
+    zip -r dist/*.whl $METADATA
+  '';
+
+  propagatedBuildInputs = [
+    absl-py
+    attrs
+    matplotlib
+    numpy
+    opencv4
+    protobuf
+    six
+    wheel
+  ];
+
+  pythonImportsCheck = [ "mediapipe" ];
+
+  meta = with lib; {
+    description = "Cross-platform, customizable ML solutions for live and streaming media";
+    homepage = "https://mediapipe.dev/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80fec6354089..f7b69c100bfe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4414,6 +4414,8 @@ in {
 
   mediafile = callPackage ../development/python-modules/mediafile { };
 
+  mediapipe = callPackage ../development/python-modules/mediapipe { };
+
   meinheld = callPackage ../development/python-modules/meinheld { };
 
   meld3 = callPackage ../development/python-modules/meld3 { };
