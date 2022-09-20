From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] restream: fix quoting and unused arguments
Date: Tue, 20 Sep 2022 14:35:51 +0000
Message-ID: <192086.patch.8f16c5d38833@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086/commits/8f16c5d38833fb8b36964c4f56dfcadd3b6d2a0e
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remarkable/restream/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/remarkable/restream/default.nix b/pkgs/applications/misc/remarkable/restream/default.nix
index c383baaaa9e2..816d99e64393 100644
--- a/pkgs/applications/misc/remarkable/restream/default.nix
+++ b/pkgs/applications/misc/remarkable/restream/default.nix
@@ -1,12 +1,10 @@
 { lib
-, bash
 , stdenv
 , lz4
 , ffmpeg-full
 , fetchFromGitHub
 , openssh
 , netcat
-, makeWrapper
 }:
 
 stdenv.mkDerivation rec {
@@ -26,8 +24,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -D ${src}/restream.arm.static $out/libexec/restream.arm.static
-    install -D ${src}/reStream.sh $out/bin/restream
+    install -D '${src}/restream.arm.static' "$out/libexec/restream.arm.static"
+    install -D '${src}/reStream.sh' "$out/bin/restream"
 
     runHook postInstall
   '';
@@ -43,8 +41,7 @@ stdenv.mkDerivation rec {
       netcat
     ];
   in ''
-    # This `sed` command has the same effect as `wrapProgram`, except
-    # without .restream-wrapped store paths appearing everywhere.
+    # This `sed` command has the same effect as `wrapProgram`
     sed -i \
       '2i export PATH=$PATH''${PATH:+':'}${lib.makeBinPath deps}' \
       "$out/bin/restream"
