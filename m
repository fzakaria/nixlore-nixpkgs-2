From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] tts: fix vocoder support
Date: Fri, 19 Jun 2020 07:41:59 +0000
Message-ID: <91083.patch.36e9d8e4c2f9@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/36e9d8e4c2f9d9895bf4e88152bed10d2efb63b3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...1-fix-pwgan-vocoder-with-pytorch-1.5.patch | 29 +++++++++++++++++++
 .../python-modules/tts/default.nix            | 11 ++++++-
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/tts/0001-fix-pwgan-vocoder-with-pytorch-1.5.patch

diff --git a/pkgs/development/python-modules/tts/0001-fix-pwgan-vocoder-with-pytorch-1.5.patch b/pkgs/development/python-modules/tts/0001-fix-pwgan-vocoder-with-pytorch-1.5.patch
new file mode 100644
index 000000000000..99c7f17d736e
--- /dev/null
+++ b/pkgs/development/python-modules/tts/0001-fix-pwgan-vocoder-with-pytorch-1.5.patch
@@ -0,0 +1,29 @@
+From 52fdb799f523ff9f87c44580ce6dd8ba23dfd0e7 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Sat, 13 Jun 2020 19:36:28 +0100
+Subject: [PATCH] fix pwgan vocoder with pytorch 1.5
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ server/synthesizer.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/server/synthesizer.py b/server/synthesizer.py
+index 28cb393..2de64fa 100644
+--- a/server/synthesizer.py
++++ b/server/synthesizer.py
+@@ -187,7 +187,7 @@ class Synthesizer(object):
+                 vocoder_input = torch.FloatTensor(postnet_output.T).unsqueeze(0)
+                 if self.use_cuda:
+                     vocoder_input.cuda()
+-                wav = self.pwgan.inference(vocoder_input, hop_size=self.ap.hop_length)
++                wav = self.pwgan.inference(vocoder_input, hop_size=self.ap.hop_length).data.cpu().numpy()[0][0]
+             elif self.wavernn:
+                 vocoder_input = torch.FloatTensor(postnet_output.T).unsqueeze(0)
+                 if self.use_cuda:
+-- 
+2.26.2
+
diff --git a/pkgs/development/python-modules/tts/default.nix b/pkgs/development/python-modules/tts/default.nix
index 9c85fa9a196d..a1746496dd15 100644
--- a/pkgs/development/python-modules/tts/default.nix
+++ b/pkgs/development/python-modules/tts/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , phonemizer
 , tensorboardx
 , matplotlib
@@ -13,7 +14,7 @@
 , tqdm
 , librosa
 , unidecode
-, fetchpatch
+, parallel-wavegan
 }:
 
 buildPythonPackage rec {
@@ -38,6 +39,13 @@ buildPythonPackage rec {
       url = "https://github.com/mozilla/TTS/commit/edf257a91363c4c58b6e1c9e1a9e7f3b0b37dd17.patch";
       sha256 = "087hj13f9kf31i2nvwhkdx37y3qwgdxayzfpv0am5b3f5alsr6xb";
     })
+    # allow to load vocoder from PYTHONPATH
+    # https://github.com/mozilla/TTS/pull/426
+    (fetchpatch {
+      url = "https://github.com/mozilla/TTS/commit/edf257a91363c4c58b6e1c9e1a9e7f3b0b37dd17.patch";
+      sha256 = "087hj13f9kf31i2nvwhkdx37y3qwgdxayzfpv0am5b3f5alsr6xb";
+    })
+    ./0001-fix-pwgan-vocoder-with-pytorch-1.5.patch
   ];
 
   propagatedBuildInputs = [
@@ -53,6 +61,7 @@ buildPythonPackage rec {
     unidecode
     phonemizer
     tensorboardx
+    parallel-wavegan
   ];
 
   preBuild = ''
