From: "Adrian Chen" <adrian.chen9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add updated tensorboard
Date: Fri, 23 Jun 2023 17:31:40 +0000
Message-ID: <239419.patch.f55f2ad6c81d@nixpkgs.nixlore.dev>
In-Reply-To: <239419@nixpkgs.nixlore.dev>
References: <239419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239419/commits/f55f2ad6c81d826f4ae0b5fc33917a4ff5f3f26a
X-GitHub-Login: adrian-chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tensorboard/default.nix | 85 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/misc/tensorboard/default.nix

diff --git a/pkgs/misc/tensorboard/default.nix b/pkgs/misc/tensorboard/default.nix
new file mode 100644
index 000000000000..1ef9c1c1d235
--- /dev/null
+++ b/pkgs/misc/tensorboard/default.nix
@@ -0,0 +1,85 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, pythonAtLeast
+, pythonRelaxDepsHook
+, numpy
+, wheel
+, werkzeug
+, protobuf
+, grpcio
+, markdown
+, absl-py
+, google-auth-oauthlib
+, setuptools
+, tensorboard-data-server
+, tensorboard-plugin-wit
+, tensorboard-plugin-profile
+}:
+
+# tensorflow/tensorboard is built from a downloaded wheel, because
+# https://github.com/tensorflow/tensorboard/issues/719 blocks
+# buildBazelPackage.
+
+buildPythonPackage rec {
+  pname = "tensorboard";
+  version = "2.13.0";
+  format = "wheel";
+  disabled = pythonOlder "3.6" || pythonAtLeast "3.12";
+
+  src = fetchPypi {
+    inherit pname version format;
+    dist = "py3";
+    python = "py3";
+    sha256 = "ab69961ebddbddc83f5fa2ff9233572bdad5b883778c35e4fe94bf1798bd8481";
+  };
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "google-auth-oauthlib"
+    "protobuf"
+  ];
+
+  propagatedBuildInputs = [
+    absl-py
+    grpcio
+    google-auth-oauthlib
+    markdown
+    numpy
+    protobuf
+    setuptools
+    tensorboard-data-server
+    tensorboard-plugin-profile
+    tensorboard-plugin-wit
+    werkzeug
+    # not declared in install_requires, but used at runtime
+    # https://github.com/NixOS/nixpkgs/issues/73840
+    wheel
+  ];
+
+  # in the absence of a real test suite, run cli and imports
+  checkPhase = ''
+    $out/bin/tensorboard --help > /dev/null
+  '';
+
+  pythonImportsCheck = [
+    "tensorboard"
+    "tensorboard.backend"
+    "tensorboard.compat"
+    "tensorboard.data"
+    "tensorboard.plugins"
+    "tensorboard.summary"
+    "tensorboard.util"
+  ];
+
+  meta = with lib; {
+    description = "TensorFlow's Visualization Toolkit";
+    homepage = "https://www.tensorflow.org/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c253a072d8bc..fab32c9c7ed4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12982,6 +12982,8 @@ with pkgs;
 
   telescope = callPackage ../applications/networking/browsers/telescope { };
 
+  tensorboard = callPackage ../misc/tensorboard { };
+
   termcolor = callPackage ../development/libraries/termcolor { };
 
   termscp = callPackage ../tools/networking/termscp {
