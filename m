From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.detectron2: init at 0.2.1
Date: Sat, 24 Apr 2021 11:30:45 +0000
Message-ID: <120517.patch.17ad7eb23805@nixpkgs.nixlore.dev>
In-Reply-To: <120517@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517/commits/17ad7eb238056cc93e408daeccfad7197412d691
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detectron2/default.nix     | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/detectron2/default.nix

diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
new file mode 100644
index 000000000000..33a45b8c6992
--- /dev/null
+++ b/pkgs/development/python-modules/detectron2/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildPythonPackage
+, cloudpickle
+, cython
+, fetchFromGitHub
+, fvcore
+, matplotlib
+, pycocotools
+, pydot
+, pytest
+, pytestrunner
+, pytorch
+, pyyaml
+, tensorflow-tensorboard
+, tqdm
+, which
+}:
+
+buildPythonPackage rec {
+  name = "detectron2";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "facebookresearch";
+    repo = "detectron2";
+    rev = "v${version}";
+    sha256 = "0icy7pxgj83bir26z6qfb3wxas45jii4agldwf70my2fngp23qpj";
+  };
+
+  nativeBuildInputs = [
+    which
+  ];
+
+  propagatedBuildInputs = [
+    cython
+    pyyaml
+    pytorch
+    pydot
+    tqdm
+    cloudpickle
+    fvcore
+    matplotlib
+    pycocotools
+    tensorflow-tensorboard
+  ];
+
+  doCheck = false;
+
+  checkInputs = [
+    pytest
+    pytestrunner
+  ];
+
+  meta = with lib; {
+    description = "Facebooks's next-generation platform for object detection, segmentation and other visual recognition tasks";
+    homepage = "https://github.com/facebookresearch/detectron2";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f1c571863d0..83ce9389edbb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2464,6 +2464,8 @@ self: super: with self; {
 
   detect-secrets = callPackage ../development/python-modules/detect-secrets { };
 
+  detectron2 = callPackage ../development/python-modules/detectron2 { };
+
   devito = callPackage ../development/python-modules/devito { };
 
   devolo-home-control-api = callPackage ../development/python-modules/devolo-home-control-api { };
