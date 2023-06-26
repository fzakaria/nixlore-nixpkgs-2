From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-whisper-cpp: refactor
Date: Mon, 26 Jun 2023 13:43:19 +0000
Message-ID: <239935.patch.a7e6734a25a2@nixpkgs.nixlore.dev>
In-Reply-To: <239935@nixpkgs.nixlore.dev>
References: <239935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239935/commits/a7e6734a25a28f22be134370ad44d5e4610370e2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/openai-whisper-cpp/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
index c41c461acf0b..f6d83690824f 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ b/pkgs/tools/audio/openai-whisper-cpp/default.nix
@@ -31,8 +31,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ SDL2 ] ++ lib.optionals stdenv.isDarwin [ Accelerate CoreGraphics CoreML CoreVideo ];
 
-  WHISPER_COREML = lib.optionalString stdenv.isDarwin "1";
-  WHISPER_COREML_ALLOW_FALLBACK = lib.optionalString stdenv.isDarwin "1";
+  env = lib.optionalAttrs stdenv.isDarwin {
+    WHISPER_COREML = "1";
+    WHISPER_COREML_ALLOW_FALLBACK = "1";
+  };
+
   makeFlags = [ "main" "stream" ];
 
   installPhase = ''
