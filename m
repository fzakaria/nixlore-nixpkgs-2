From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tts: relax cython constraint
Date: Sat, 09 Jul 2022 17:45:44 +0000
Message-ID: <180882.patch.78137411f2d2@nixpkgs.nixlore.dev>
In-Reply-To: <180882@nixpkgs.nixlore.dev>
References: <180882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180882/commits/78137411f2d257bae45dc6fb1d70af69a10ae2e9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/tts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
index 0072c8c26028..159d68feac0f 100644
--- a/pkgs/tools/audio/tts/default.nix
+++ b/pkgs/tools/audio/tts/default.nix
@@ -43,6 +43,7 @@ python.pkgs.buildPythonApplication rec {
 
   postPatch = let
     relaxedConstraints = [
+      "cython"
       "gruut"
       "librosa"
       "mecab-python3"
