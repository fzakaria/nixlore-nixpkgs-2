From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.torchaudio: init at 0.13.0
Date: Sat, 26 Nov 2022 22:25:17 +0000
Message-ID: <203136.patch.09ca781ac40b@nixpkgs.nixlore.dev>
In-Reply-To: <203136@nixpkgs.nixlore.dev>
References: <203136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203136/commits/09ca781ac40bfa67e811df732ddb26a356d8ae82
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchaudio/default.nix     | 121 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 123 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchaudio/default.nix

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
new file mode 100644
index 000000000000..80affbc0bbd3
--- /dev/null
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -0,0 +1,121 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
+
+# build
+, cmake
+, ninja
+, pkg-config
+
+# runtime
+, boost
+, lame
+, libogg
+, libvorbis
+, flac
+, kaldi
+, libopus
+, openfst
+, opusfile
+, bzip2
+, opencore-amr
+, sox
+, xz
+, zlib
+
+# kaldi build
+, openblas
+, icu
+
+# propagates
+, torch
+, pybind11
+
+# tests
+}:
+
+let
+  pname = "torchaudio";
+  version = "0.13.0";
+in
+
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "audio";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-66WwbxLGvJ1hEuEUKgpxGIniFAGy7nugrMd5WzIZ5/I=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/use-system-libs.diff?h=python-torchaudio";
+      hash = "sha256-am1Un/y54/pH+JDxedvkHZWy7ThvTlMVsGlVZwWSgL0=";
+    })
+  ];
+
+  postPatch = ''
+    (cd third_party/kaldi/submodule && patch -p1 < ../kaldi.patch)
+
+    for dep in sox bzip2 lzma zlib; do
+      echo "add_library($dep INTERFACE)" > third_party/$dep/CMakeLists.txt
+    done
+
+    sed -i '/_fetch_third_party_libraries()$/d' setup.py
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    pybind11
+  ];
+
+  preConfigure = ''
+    export cmakeBuilDir=$(pwd)
+  '';
+
+  cmakeFlags = [
+    "-DKALDI_INCLUDE_DIRS=${lib.getDev kaldi}/include"
+  ];
+
+
+  buildInputs = [
+    boost
+    bzip2
+    lame
+    libogg
+    flac
+    libvorbis
+    libopus
+    openfst
+    opusfile
+    opencore-amr
+    pybind11
+    torch
+    sox
+    xz
+    zlib
+  ];
+
+  preBuild = ''
+    cd ..
+  '';
+
+  propagatedBuildInputs = [
+    torch
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/pytorch/audio/releases/tag/v${version}";
+    description = "Data manipulation and transformation for audio signal processing, powered by PyTorch";
+    homepage = "https://github.com/pytorch/audio";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26071b03393a..aad92fbd37a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11292,6 +11292,8 @@ self: super: with self; {
 
   torch-tb-profiler = callPackage ../development/python-modules/torch-tb-profiler/default.nix { };
 
+  torchaudio = callPackage ../development/python-modules/torchaudio/default.nix { };
+
   torchaudio-bin = callPackage ../development/python-modules/torchaudio/bin.nix { };
 
   torchgpipe = callPackage ../development/python-modules/torchgpipe { };
