From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add license
Date: Sat, 04 Jul 2020 13:14:38 +0000
Message-ID: <92269.patch.cd10a38e9b46@nixpkgs.nixlore.dev>
In-Reply-To: <92269@nixpkgs.nixlore.dev>
References: <92269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92269/commits/cd10a38e9b4629f315c3c5669a4bfc75155b37b0
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/picoloop/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/picoloop/default.nix b/pkgs/applications/audio/picoloop/default.nix
index 7cf84de1bcd0..1dc9c70af87b 100644
--- a/pkgs/applications/audio/picoloop/default.nix
+++ b/pkgs/applications/audio/picoloop/default.nix
@@ -38,12 +38,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/{bin,share}
     cp PatternPlayer_debian_RtAudio_sdl20 $out/bin/picoloop
-    cp font.* $out/share
+    cp {font.*,LICENSE} $out/share
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Picoloop is a synth and a stepsequencer (a clone of the famous nanoloop).";
     homepage = "https://github.com/yoyz/picoloop";
-    platforms = stdenv.lib.platforms.linux;
+    platforms = platforms.linux;
+    license = licenses.bsd3;
   };
 }
