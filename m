From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.trainer: rename from coqui-trainer
Date: Thu, 17 Nov 2022 13:29:10 +0000
Message-ID: <201632.patch.ad3e05e91069@nixpkgs.nixlore.dev>
In-Reply-To: <201632@nixpkgs.nixlore.dev>
References: <201632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201632/commits/ad3e05e91069080931ca65d55df1a740be4dfc38
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coqui-trainer/default.nix  | 64 -------------------
 .../python-modules/trainer/default.nix        | 64 +++++++++++++++++++
 pkgs/tools/audio/tts/default.nix              |  2 +-
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 67 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/development/python-modules/coqui-trainer/default.nix
 create mode 100644 pkgs/development/python-modules/trainer/default.nix

diff --git a/pkgs/development/python-modules/coqui-trainer/default.nix b/pkgs/development/python-modules/coqui-trainer/default.nix
deleted file mode 100644
index 4c77506b9881..000000000000
--- a/pkgs/development/python-modules/coqui-trainer/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchpatch
-, fetchFromGitHub
-, pythonAtLeast
-
-, coqpit
-, fsspec
-, torch-bin
-, tensorboardx
-, protobuf
-
-, pytestCheckHook
-, soundfile
-, torchvision-bin
-}:
-
-let
-  pname = "coqui-trainer";
-  version = "0.0.16";
-in
-buildPythonPackage {
-  inherit pname version;
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "coqui-ai";
-    repo = "Trainer";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-G2qFQEO5OOEI2jsb+zXsO8cbC13o7pqAC2xkFrhGkLc=";
-  };
-
-  postPatch = ''
-    sed -i 's/^protobuf.*/protobuf/' requirements.txt
-  '';
-
-  propagatedBuildInputs = [
-    coqpit
-    fsspec
-    torch-bin
-    soundfile
-    tensorboardx
-    protobuf
-  ];
-
-  # only one test and that requires training data from the internet
-  doCheck = false;
-
-  checkInputs = [
-    pytestCheckHook
-    torchvision-bin
-  ];
-
-  pythonImportsCheck = [
-    "trainer"
-  ];
-
-  meta = with lib; {
-    description = "A general purpose model trainer, as flexible as it gets";
-    homepage = "https://github.com/coqui-ai/Trainer";
-    license = licenses.asl20;
-    maintainers = teams.tts.members;
-  };
-}
diff --git a/pkgs/development/python-modules/trainer/default.nix b/pkgs/development/python-modules/trainer/default.nix
new file mode 100644
index 000000000000..627c21ee4bf0
--- /dev/null
+++ b/pkgs/development/python-modules/trainer/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, buildPythonPackage
+, fetchpatch
+, fetchFromGitHub
+, pythonAtLeast
+
+, coqpit
+, fsspec
+, torch-bin
+, tensorboardx
+, protobuf
+
+, pytestCheckHook
+, soundfile
+, torchvision-bin
+}:
+
+let
+  pname = "trainer";
+  version = "0.0.16";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "coqui-ai";
+    repo = "Trainer";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-G2qFQEO5OOEI2jsb+zXsO8cbC13o7pqAC2xkFrhGkLc=";
+  };
+
+  postPatch = ''
+    sed -i 's/^protobuf.*/protobuf/' requirements.txt
+  '';
+
+  propagatedBuildInputs = [
+    coqpit
+    fsspec
+    torch-bin
+    soundfile
+    tensorboardx
+    protobuf
+  ];
+
+  # only one test and that requires training data from the internet
+  doCheck = false;
+
+  checkInputs = [
+    pytestCheckHook
+    torchvision-bin
+  ];
+
+  pythonImportsCheck = [
+    "trainer"
+  ];
+
+  meta = with lib; {
+    description = "A general purpose model trainer, as flexible as it gets";
+    homepage = "https://github.com/coqui-ai/Trainer";
+    license = licenses.asl20;
+    maintainers = teams.tts.members;
+  };
+}
diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
index 4e9148db9663..36f485d2b9a0 100644
--- a/pkgs/tools/audio/tts/default.nix
+++ b/pkgs/tools/audio/tts/default.nix
@@ -71,7 +71,6 @@ python.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python.pkgs; [
     anyascii
     coqpit
-    coqui-trainer
     flask
     fsspec
     gdown
@@ -92,6 +91,7 @@ python.pkgs.buildPythonApplication rec {
     torch-bin
     torchaudio-bin
     tqdm
+    trainer
     umap-learn
     unidic-lite
     webrtcvad
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 11993bfa5c9f..434d8509d39b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1580,8 +1580,6 @@ self: super: with self; {
 
   coqpit = callPackage ../development/python-modules/coqpit { };
 
-  coqui-trainer = callPackage ../development/python-modules/coqui-trainer {};
-
   cepa = callPackage ../development/python-modules/cepa { };
 
   cerberus = callPackage ../development/python-modules/cerberus { };
@@ -11250,6 +11248,8 @@ self: super: with self; {
 
   trackpy = callPackage ../development/python-modules/trackpy { };
 
+  trainer = callPackage ../development/python-modules/trainer {};
+
   traitlets = callPackage ../development/python-modules/traitlets { };
 
   traits = callPackage ../development/python-modules/traits { };
