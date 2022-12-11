From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Mixxx: adding jack support for portaudio
Date: Sun, 11 Dec 2022 19:59:02 +0000
Message-ID: <205671.patch.ab73d1b7e465@nixpkgs.nixlore.dev>
In-Reply-To: <205671@nixpkgs.nixlore.dev>
References: <205671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205671/commits/ab73d1b7e4654aca6f9b80315d8dea460bdfaf37
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mixxx: adding jack support for portaudio
---
 pkgs/applications/audio/mixxx/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index 76c5de75ef54..f757bf01912a 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -14,6 +14,7 @@
 , libebur128
 , libGLU
 , libid3tag
+, libjack2
 , libkeyfinder
 , libmad
 , libmodplug
@@ -63,6 +64,11 @@ mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config ];
 
+  # Can be removed when #157561 is merged
+  portaudio-with-jack = portaudio.overrideAttrs (oldPortaudioAttrs: {
+    buildInputs = oldPortaudioAttrs.buildInputs ++ [ libjack2 ];
+  });
+
   buildInputs = [
     chromaprint
     faad2
@@ -90,7 +96,7 @@ mkDerivation rec {
     mp4v2
     opusfile
     pcre
-    portaudio
+    portaudio-with-jack
     portmidi
     protobuf
     qtbase
