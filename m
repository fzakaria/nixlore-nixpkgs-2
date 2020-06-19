From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] parallel-wavegan: init at 2020-03-22
Date: Fri, 19 Jun 2020 07:42:00 +0000
Message-ID: <91083.patch.0a326a5a64eb@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/0a326a5a64eb9fd0710062ff51585787c50741cd
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../parallel-wavegan/default.nix              | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/parallel-wavegan/default.nix

diff --git a/pkgs/development/python-modules/parallel-wavegan/default.nix b/pkgs/development/python-modules/parallel-wavegan/default.nix
new file mode 100644
index 000000000000..de22d326f191
--- /dev/null
+++ b/pkgs/development/python-modules/parallel-wavegan/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestrunner
+, numpy
+, matplotlib
+, pytorch
+, tqdm
+, soundfile
+, librosa
+, yq
+, h5py
+, tensorboardx
+, flake8
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "parallel-wavegan";
+  version = "unstable-2020-03-22";
+
+  src = fetchFromGitHub {
+    owner = "erogol";
+    repo = "ParallelWaveGAN";
+    rev = "46a6fb884132887b2de8724253415293dfac7fa8";
+    sha256 = "18paa27iz6gxp53jn3ii6wwcawqvhgbd1vawz20z927sicc5z5yg";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    matplotlib
+    pytorch
+    tqdm
+    soundfile
+    librosa
+    yq
+    h5py
+    tensorboardx
+  ];
+
+  postPatch = ''
+    # License of kaldiio is unclear, looks propritary
+    # Since its only used for training, skip it for now.
+    sed -i -e '/kaldiio/d' setup.py
+  '';
+
+  # requires not packaged dependencies
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "parallel_wavegan.models"
+    "parallel_wavegan.optimizers"
+    # FIXME: needs kaldiio
+    #"parallel_wavegan.datasets"
+    "parallel_wavegan.layers"
+  ];
+
+  buildInputs = [
+    pytestrunner
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/erogol/ParallelWaveGAN";
+    description = "ParallelWaveGAN adaptation for Mozilla TTS";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa mic92 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c16ce981785f..c21c7d2fb012 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4953,6 +4953,8 @@ in {
 
   parsedatetime = callPackage ../development/python-modules/parsedatetime { };
 
+  parallel-wavegan = callPackage ../development/python-modules/parallel-wavegan { };
+
   param = callPackage ../development/python-modules/param { };
 
   paramiko = callPackage ../development/python-modules/paramiko { };
