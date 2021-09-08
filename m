From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dm-sonnet: 1.33 -> 2.0.0
Date: Wed, 08 Sep 2021 07:51:33 +0000
Message-ID: <137079.patch.c9a781c081f3@nixpkgs.nixlore.dev>
In-Reply-To: <137079@nixpkgs.nixlore.dev>
References: <137079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137079/commits/c9a781c081f377ea668468b62ee78424b277d7c5
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dm-sonnet/default.nix      | 105 ++++++------------
 1 file changed, 33 insertions(+), 72 deletions(-)

diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
index f465ac200d42..cbef86aa42ca 100644
--- a/pkgs/development/python-modules/dm-sonnet/default.nix
+++ b/pkgs/development/python-modules/dm-sonnet/default.nix
@@ -1,90 +1,51 @@
-{ lib
-, fetchFromGitHub
-, bazel_0_26
-, buildBazelPackage
+{ absl-py
 , buildPythonPackage
-, git
-, python
-, six
-, absl-py
-, semantic-version
-, contextlib2
-, wrapt
+, dm-tree
+, fetchPypi
+, isPy3k
+, lib
+, numpy
+, tabulate
 , tensorflow
-, tensorflow-probability
-, tensorflow-estimator
+, wrapt
 }:
 
-let
-  version = "1.33";
-
-  # first build all binaries and generate setup.py using bazel
-  bazel-build = buildBazelPackage {
-    bazel = bazel_0_26;
-
-    name = "dm-sonnet-bazel-${version}";
-
-    src = fetchFromGitHub {
-      owner = "deepmind";
-      repo = "sonnet";
-      rev = "v${version}";
-      sha256 = "1nqsja1s8jrkq6v1whgh7smk17313mjr9vs3k5c1m8px4yblzhqc";
-    };
-
-    nativeBuildInputs = [
-      git # needed to fetch the bazel deps (protobuf in particular)
-    ];
-
-    # see https://github.com/deepmind/sonnet/blob/master/docs/INSTALL.md
-    bazelTarget = ":install";
-
-    fetchAttrs = {
-      sha256 = "09dzxs2v5wpiaxrz7qj257q1fbx0gxwbk0jyx58n81m5kys7yj9k";
-    };
-
-    buildAttrs = {
-      preBuild = ''
-        patchShebangs .
-      '';
-
-      installPhase = ''
-        # do not generate a wheel, instead just copy the generated files to $out to be installed by buildPythonPackage
-        sed -i 's,.*bdist_wheel.*,cp -rL . "$out"; exit 0,' bazel-bin/install
-
-        # the target directory "dist" does not actually matter since we're not generating a wheel
-        bazel-bin/install dist
-      '';
-    };
-  };
-
-# now use pip to install the package prepared by bazel
-in buildPythonPackage {
+buildPythonPackage rec {
   pname = "dm-sonnet";
-  inherit version;
-
-  src = bazel-build;
+  version = "2.0.0";
+  format  = "wheel";
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit version format;
+    pname = "dm_sonnet";
+    dist = "py3";
+    python = "py3";
+    sha256 = "sha256:042bj4d75ka5yamscbqhladrrxnnrp1awsq2h2pcma30a29n8fbp";
+  };
 
   propagatedBuildInputs = [
-    six
     absl-py
-    semantic-version
-    contextlib2
+    dm-tree
+    numpy
+    tabulate
     wrapt
-    tensorflow
-    tensorflow-probability
-    tensorflow-estimator
   ];
 
-  # not sure how to properly run the real test suite -- through bazel?
+  # The wheel does not contain the official test suite. Unfortunately, we cannot
+  # use pythonImportsCheckHook because sonnet requires tensorflow, although it
+  # is not in the requirements.txt. Furthermore, checkInputs are not available
+  # in the pythonImportsCheckHook phase. The tensorflow dependency is
+  # intentionally elided since the user may want to select, eg. tensorflow-gpu.
+  checkInputs = [ tensorflow ];
   checkPhase = ''
-    ${python.interpreter} -c "import sonnet"
+    python -c "import sonnet"
   '';
 
   meta = with lib; {
-    description = "TensorFlow-based neural network library";
-    homepage = "https://sonnet.dev";
-    license = licenses.asl20;
+    description = "Sonnet is a library for building neural networks in TensorFlow.";
+    homepage    = "https://sonnet.dev";
+    license     = licenses.asl20;
     maintainers = with maintainers; [ timokau ];
-    platforms = platforms.linux;
   };
 }
