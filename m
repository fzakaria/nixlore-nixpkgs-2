From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [openai-whisper-cpp] update to latest upstream/master
Date: Wed, 09 Aug 2023 21:20:32 +0000
Message-ID: <248204.patch.4ce19f210e4b@nixpkgs.nixlore.dev>
In-Reply-To: <248204@nixpkgs.nixlore.dev>
References: <248204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248204/commits/4ce19f210e4b38c8213e5fff473bcef2a6ca531d
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/openai-whisper-cpp/default.nix           | 6 +++---
 pkgs/tools/audio/openai-whisper-cpp/download-models.patch | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
index f6d83690824f..30505d9710c3 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ b/pkgs/tools/audio/openai-whisper-cpp/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "whisper-cpp";
-  version = "1.4.0";
+  version = "1.4.3-ALPHA-a4bb2df3";
 
   src = fetchFromGitHub {
     owner = "ggerganov";
     repo = "whisper.cpp";
-    rev = "refs/tags/v${version}" ;
-    hash = "sha256-176MpooVQrq1dXC62h8Yyyhw6IjCA50tp1J4DQPSePQ=";
+    rev = "a4bb2df36aeb4e6cfb0c1ca9fbcf749ef39cc852";
+    hash = "sha256-AaENGQcdxCjqp0+sZwv4CUXYn7EKyb2KxUD4s3SkI8k=";
   };
 
   # The upstream download script tries to download the models to the
diff --git a/pkgs/tools/audio/openai-whisper-cpp/download-models.patch b/pkgs/tools/audio/openai-whisper-cpp/download-models.patch
index 39cb00c3a0c3..5ce11c1b7adc 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/download-models.patch
+++ b/pkgs/tools/audio/openai-whisper-cpp/download-models.patch
@@ -21,15 +21,15 @@ index 749b409..831f4c0 100755
  # Whisper models
  models=( "tiny.en" "tiny" "base.en" "base" "small.en" "small" "medium.en" "medium" "large-v1" "large" )
  
-@@ -54,8 +42,6 @@ fi
+@@ -60,7 +60,7 @@ fi
  
  printf "Downloading ggml model $model from '$src' ...\n"
  
--cd $models_path
--
+-cd "$models_path"
++#cd "$models_path" - DISABLED BY NIXPKGS PATCH
+ 
  if [ -f "ggml-$model.bin" ]; then
      printf "Model $model already exists. Skipping download.\n"
-     exit 0
 @@ -77,7 +63,7 @@ if [ $? -ne 0 ]; then
      exit 1
  fi
