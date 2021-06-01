From: "Rakesh4G" <rakeshgupta4u@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.keras-tuner : init at 1.0.2
Date: Tue, 01 Jun 2021 11:21:37 +0000
Message-ID: <125202.patch.9204a8324a12@nixpkgs.nixlore.dev>
In-Reply-To: <125202@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202/commits/9204a8324a12b3466f7195755168ce7cff516fa2
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keras-tuner/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/keras-tuner/default.nix

diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
new file mode 100644
index 000000000000..993fd51b0879
--- /dev/null
+++ b/pkgs/development/python-modules/keras-tuner/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pytestCheckHook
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
+    scikitlearn
+    future
+    tqdm
+    scipy
+    requests
+    tabulate
+    terminaltables
+    tensorflow_2
+    tensorflow-tensorboard_2
+  ];
+  checkInputs = [
+    pytest
+    pytestCheckHook
+  ];
+  meta = with lib; {
+    homepage = "https://keras-team.github.io/keras-tuner";
+    description = "Hyperparameter tuning for TensorFlow/Keras";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rakesh4g ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5444bff767c6..fe99ef173ef3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3705,6 +3705,8 @@ in {
 
   keras-preprocessing = callPackage ../development/python-modules/keras-preprocessing { };
 
+  keras-tuner = callPackage ../development/python-modules/keras-tuner { };
+
   kerberos = callPackage ../development/python-modules/kerberos { };
 
   keyring = callPackage ../development/python-modules/keyring { };
