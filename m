From: "JBetz" <joebetz91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] portaudio: check target platform rather than host for deciding whether to include ALSA
Date: Sat, 04 Feb 2023 03:40:50 +0000
Message-ID: <214474.patch.9a079a4cb98e@nixpkgs.nixlore.dev>
In-Reply-To: <214474@nixpkgs.nixlore.dev>
References: <214474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214474/commits/9a079a4cb98e0cd79416dadba2bc48c95313aeae
X-GitHub-Login: JBetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/portaudio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index a2ab6060bda7..107ecbe039ce 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -10,7 +10,8 @@
 , CoreAudio
 , CoreServices
 , Carbon
-, withALSA ? stdenv.hostPlatform.isLinux && !stdenv.isDarwin }:
+, withALSA ? !stdenv.targetPlatform.isWindows && !stdenv.isDarwin
+}:
 
 stdenv.mkDerivation rec {
   pname = "portaudio";
