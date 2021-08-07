From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.spleeter: init at 2.2.2
Date: Sat, 07 Aug 2021 19:03:17 +0000
Message-ID: <133039.patch.da8c42e7c579@nixpkgs.nixlore.dev>
In-Reply-To: <133039@nixpkgs.nixlore.dev>
References: <133039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133039/commits/da8c42e7c579e66c83e70074419d48bde008f29a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spleeter/default.nix       | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/python-modules/spleeter/default.nix

diff --git a/pkgs/development/python-modules/spleeter/default.nix b/pkgs/development/python-modules/spleeter/default.nix
new file mode 100644
index 000000000000..4bf1be8c1ece
--- /dev/null
+++ b/pkgs/development/python-modules/spleeter/default.nix
@@ -0,0 +1,91 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchurl
+, runCommand
+, ffmpeg
+, ffmpeg-python
+, httpx
+, librosa
+, norbert
+, numpy
+, pandas
+, poetry-core
+, pytest-forked
+, pytestCheckHook
+, tensorflow
+, typer
+}:
+
+buildPythonPackage rec {
+  pname = "spleeter";
+  version = "2.2.2";
+
+  src = fetchFromGitHub {
+    owner = "deezer";
+    repo = pname;
+    # release not tagged: this is the revision that bumps the version in pyproject.toml
+    rev = "72e62a7770c8c1bfec674741f578d8ca5eb3a09b";
+    sha256 = "1zsdz3x1zrlrb4bhzf1i5d29l9y4a4pax7f53qz2a1p9cb9cvg92";
+  };
+  format = "pyproject";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'ffmpeg-python = "0.2.0"' 'ffmpeg-python = "*"' \
+      --replace 'httpx = {extras = ["http2"], version = "^0.16.1"}' 'httpx = "*"' \
+      --replace 'librosa = "0.8.0"' 'librosa = "*"' \
+      --replace 'norbert = "0.2.1"' 'norbert = "*"' \
+      --replace 'numpy = "<1.19.0,>=1.16.0"' 'numpy = "*"' \
+      --replace 'pandas = "1.1.2"' 'pandas = "*"' \
+      --replace 'tensorflow = "2.3.0"' 'tensorflow = "*"' \
+      --replace 'typer = "^0.3.2"' 'typer = "*"' \
+      --replace 'python = ">=3.6.1,<3.9"' 'python = "*"'
+  '';
+  nativeBuildInputs = [ poetry-core ];
+  propagatedBuildInputs = [
+    ffmpeg-python
+    httpx
+    librosa
+    norbert
+    numpy
+    pandas
+    tensorflow
+    typer
+  ];
+
+  checkInputs = [ pytestCheckHook pytest-forked ffmpeg ];
+  preCheck = let
+    model2Stems = fetchurl {
+      url = "https://github.com/deezer/spleeter/releases/download/v1.4.0/2stems.tar.gz";
+      sha256 = "14nn5cakj2n8xxc3j7y692w9gy2xfj38m905ifg2cx18vlwhpagk";
+    };
+    model2StemsUnpacked = runCommand "2stems" {} ''
+      mkdir $out
+      tar -C $out -zxf ${model2Stems}
+    '';
+  in ''
+    export NUMBA_CACHE_DIR="$(mktemp -d)"
+    rm -r spleeter/
+    mkdir pretrained_models
+    ln -s ${model2StemsUnpacked} pretrained_models/2stems
+  '';
+  pytestFlagsArray = [ "tests/" ];
+  disabledTestPaths = [
+    # we don't yet package musdb, required for this functionality
+    "tests/test_eval.py"
+    # requires network access
+    "tests/test_github_model_provider.py"
+  ];
+  # only testing against 2stems to limit download size
+  disabledTests = [ "4stems" "5stems" ];
+
+  pythonImportsCheck = [ "spleeter" ];
+
+  meta = {
+    homepage = "https://github.com/deezer/spleeter";
+    description = "Audio source separation library including pretrained models";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ris ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad08cb107d56..a53696a76b85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22989,6 +22989,8 @@ in
 
   spleen = callPackage ../data/fonts/spleen { inherit (buildPackages.xorg) mkfontscale; };
 
+  spleeter = with python3Packages; toPythonApplication spleeter;
+
   stilo-themes = callPackage ../data/themes/stilo { };
 
   sudo-font = callPackage ../data/fonts/sudo { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8658b3435383..435715971abd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8322,6 +8322,8 @@ in {
 
   spidev = callPackage ../development/python-modules/spidev { };
 
+  spleeter = callPackage ../development/python-modules/spleeter { };
+
   splinter = callPackage ../development/python-modules/splinter { };
 
   spotipy = callPackage ../development/python-modules/spotipy { };
