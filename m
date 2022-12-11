From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidsoap: use youtube-dl from PATH
Date: Sun, 11 Dec 2022 17:57:30 +0000
Message-ID: <205655.patch.51dbbcc61c6f@nixpkgs.nixlore.dev>
In-Reply-To: <205655@nixpkgs.nixlore.dev>
References: <205655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205655/commits/51dbbcc61c6f6451ea13cb296029649cf83c6fb5
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default youtube-dl is very slow and seems to be not working. there
is currently no way to use some alternative since it's hardcoded in the
wrapper.

Also we probably don't want to rebuild liquidsoap for every youtube-dl
upgrade.
---
 pkgs/tools/audio/liquidsoap/full.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
index 411aaece5329..c03b549cf212 100644
--- a/pkgs/tools/audio/liquidsoap/full.nix
+++ b/pkgs/tools/audio/liquidsoap/full.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, makeWrapper, fetchurl, which, pkg-config
 , libjpeg
 , ocamlPackages
-, awscli2, curl, ffmpeg, youtube-dl
-, runtimePackages ? [ awscli2 curl ffmpeg youtube-dl ]
+, awscli2, curl, ffmpeg
+, runtimePackages ? [ awscli2 curl ffmpeg ]
 }:
 
 let
@@ -91,7 +91,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Swiss-army knife for multimedia streaming";
     homepage = "https://www.liquidsoap.info/";
-    maintainers = with maintainers; [ dandellion ehmry ];
+    maintainers = with maintainers; [ dandellion ehmry lassulus ];
     license = licenses.gpl2Plus;
     platforms = ocamlPackages.ocaml.meta.platforms or [];
   };
