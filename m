From: "ranfdev" <ranfdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tortoise-tts: init at 2.3.0
Date: Wed, 08 Jun 2022 16:33:01 +0000
Message-ID: <176924.patch.311cc0ed3479@nixpkgs.nixlore.dev>
In-Reply-To: <176924@nixpkgs.nixlore.dev>
References: <176924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176924/commits/311cc0ed3479de01db637a78128d67655ec5a28c
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a commit newer than version 2.3.0 because the cli interface got added later... Not sure what I should put
as the version
---
 .../rotary-embedding-torch/default.nix        | 15 ++++--
 .../python-modules/tortoise-tts/default.nix   | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 66 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/tortoise-tts/default.nix

diff --git a/pkgs/development/python-modules/rotary-embedding-torch/default.nix b/pkgs/development/python-modules/rotary-embedding-torch/default.nix
index b5365ef85a69..77f2d1302900 100644
--- a/pkgs/development/python-modules/rotary-embedding-torch/default.nix
+++ b/pkgs/development/python-modules/rotary-embedding-torch/default.nix
@@ -1,15 +1,20 @@
-{ python3Packages, lib }:
+{ buildPythonPackage
+, fetchPypi
+, lib
+, pytorch-bin
+, einops
+}:
 
-python3Packages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "rotary-embedding-torch";
   version = "0.1.5";
-  src = python3Packages.fetchPypi {
+  src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-OgUvFk6fQtbbxZMWHZA6MwA8uRkP3GC3GbO7MflcjPY=";
   };
   propagatedBuildInputs = [
-    python3Packages.pytorch-bin
-    python3Packages.einops
+    pytorch-bin
+    einops
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/tortoise-tts/default.nix b/pkgs/development/python-modules/tortoise-tts/default.nix
new file mode 100644
index 000000000000..3a89a7c90cb5
--- /dev/null
+++ b/pkgs/development/python-modules/tortoise-tts/default.nix
@@ -0,0 +1,52 @@
+{ buildPythonPackage
+, python
+, pytorch-bin
+, librosa
+, inflect
+, tqdm
+, unidecode
+, tokenizers
+, transformers
+, einops
+, progressbar
+, torchaudio-bin
+, rotary-embedding-torch
+, lib
+, fetchFromGitHub
+}:
+
+buildPythonPackage {
+  pname = "tortoise-tts";
+  version = "2.3.0";
+  src = fetchFromGitHub {
+    owner = "neonbjb";
+    repo = "tortoise-tts";
+    rev = "a9e64e216d871f52c091465f2a2a8e503737a69c";
+    sha256 = "sha256-PrWNc6NN7lPoZqfif5XjpPo5q5O/vWo6EqtR9m5jkss=";
+  };
+  propagatedBuildInputs = [
+    pytorch-bin
+    librosa
+    inflect
+    tqdm
+    unidecode
+    tokenizers
+    transformers
+    einops
+    progressbar
+    torchaudio-bin
+    rotary-embedding-torch
+  ];
+  pythonImportsCheck = [ "tortoise" "torch" ];
+  doCheck = false;
+  postInstall = ''
+    mv $out/bin/tortoise_tts.py $out/bin/tortoise-tts
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/neonbjb/tortoise-tts";
+    description = "A multi-voice TTS system trained with an emphasis on quality";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ranfdev ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73693bab099b..2a3a8843c64b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30076,6 +30076,8 @@ with pkgs;
 
   tortoisehg = callPackage ../applications/version-management/tortoisehg { };
 
+  tortoise-tts = with python3.pkgs; toPythonApplication tortoise-tts;
+
   tonelib-gfx = callPackage ../applications/audio/tonelib-gfx { };
 
   tonelib-jam = callPackage ../applications/audio/tonelib-jam { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16d260b88531..145ec3adcf5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10540,6 +10540,8 @@ in {
 
   torrequest = callPackage ../development/python-modules/torrequest { };
 
+  tortoise-tts = callPackage ../development/python-modules/tortoise-tts { };
+
   total-connect-client = callPackage ../development/python-modules/total-connect-client { };
 
   towncrier = callPackage ../development/python-modules/towncrier {
