From: "Rakesh4G" <rakeshgupta4u@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyhton3Packages.keras-tuner : init at 1.0.2
Date: Tue, 01 Jun 2021 10:34:11 +0000
Message-ID: <125195.patch.914237279e3d@nixpkgs.nixlore.dev>
In-Reply-To: <125195@nixpkgs.nixlore.dev>
References: <125195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125195/commits/914237279e3dca7f6b95441839ff3c98e243c8f8
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix            |  4 ++
 ...\python-modules\\keras-tuner\\default.nix" | 47 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 "pkgs\\development\\python-modules\\keras-tuner\\default.nix"

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 64adafc62073..16fe08a60668 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8561,6 +8561,10 @@ in {
 
   vega = callPackage ../development/python-modules/vega { };
 
+  keras-preprocessing = callPackage ../development/python-modules/keras-preprocessing { };
+  
+  keras-tuner = callPackage ../development/python-modules/keras-tuner { };
+
   vega_datasets = callPackage ../development/python-modules/vega_datasets { };
 
   venstarcolortouch = callPackage ../development/python-modules/venstarcolortouch { };
diff --git "a/pkgs\\development\\python-modules\\keras-tuner\\default.nix" "b/pkgs\\development\\python-modules\\keras-tuner\\default.nix"
new file mode 100644
index 000000000000..f7a2709342d8
--- /dev/null
+++ "b/pkgs\\development\\python-modules\\keras-tuner\\default.nix"
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, colorama
+, scikitlearn
+, future
+, tqdm
+, scipy
+, requests
+, tabulate
+, terminaltables
+, tensorflow_2
+, tensorflow-tensorboard_2
+ }:
+ 
+buildPythonPackage rec {
+  pname = "keras-tuner";
+  version = "1.0.2";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a9626842bc032bb0c8f3152bbc90910f50db3221f8aa980ec82ac729692707ec";
+  };
+  
+  propagatedBuildInputs = [ 
+    colorama
+	scikitlearn
+	future
+	tqdm
+	scipy
+	requests
+	tabulate
+	terminaltables
+  ];
+  checkInputs = [ 
+    pytest
+	tensorflow_2
+	tensorflow-tensorboard_2
+  ];
+  meta = {
+    homepage = "https://keras-team.github.io/keras-tuner";
+    description = "hyperparameter tuning for TensorFlow/Keras";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rakesh4g ];
+  };
+}
