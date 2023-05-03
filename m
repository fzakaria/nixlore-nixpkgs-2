From: "Hugh O'Brien" <git@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openai-whisper-cpp: 1.2.1 -> 1.4.0
Date: Wed, 03 May 2023 21:57:22 +0000
Message-ID: <229756.patch.136fd119a857@nixpkgs.nixlore.dev>
In-Reply-To: <229756@nixpkgs.nixlore.dev>
References: <229756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229756/commits/136fd119a857372e8f73b5c1602c4f901f2083a1
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/openai-whisper-cpp/default.nix           | 4 ++--
 pkgs/tools/audio/openai-whisper-cpp/download-models.patch | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
index 17aa6c5444da..9de1d75e7c01 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ b/pkgs/tools/audio/openai-whisper-cpp/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "whisper-cpp";
-  version = "1.2.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "ggerganov";
     repo = "whisper.cpp";
     rev = "refs/tags/v${version}" ;
-    hash = "sha256-gcw+tcrwCt2CynNXQZxb+WxN/0chIQIJnwUAw9JGkYA=";
+    hash = "sha256-176MpooVQrq1dXC62h8Yyyhw6IjCA50tp1J4DQPSePQ=";
   };
 
   # The upstream download script tries to download the models to the
diff --git a/pkgs/tools/audio/openai-whisper-cpp/download-models.patch b/pkgs/tools/audio/openai-whisper-cpp/download-models.patch
index 11498e6c75ee..39cb00c3a0c3 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/download-models.patch
+++ b/pkgs/tools/audio/openai-whisper-cpp/download-models.patch
@@ -1,15 +1,15 @@
 diff --git a/models/download-ggml-model.sh b/models/download-ggml-model.sh
-index 7075080..5e9c905 100755
+index 749b409..831f4c0 100755
 --- a/models/download-ggml-model.sh
 +++ b/models/download-ggml-model.sh
 @@ -9,18 +9,6 @@
- src="https://huggingface.co/datasets/ggerganov/whisper.cpp"
+ src="https://huggingface.co/ggerganov/whisper.cpp"
  pfx="resolve/main/ggml"
  
 -# get the path of this script
 -function get_script_path() {
 -    if [ -x "$(command -v realpath)" ]; then
--        echo "$(dirname $(realpath $0))"
+-        echo "$(dirname "$(realpath "$0")")"
 -    else
 -        local ret="$(cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P)"
 -        echo "$ret"
