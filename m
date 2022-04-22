From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sonic-pi: use supercollider with sc3-plugins
Date: Fri, 22 Apr 2022 20:27:38 +0000
Message-ID: <169851.patch.046cbe596811@nixpkgs.nixlore.dev>
In-Reply-To: <169851@nixpkgs.nixlore.dev>
References: <169851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169851/commits/046cbe5968114e846cd42bfe7801b09b4062cbaa
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some synths in Sonic Pi, such as the `:piano` synth, require sc3-plugins
to be loaded in SuperCollider

Ref: https://github.com/sonic-pi-net/sonic-pi/blob/dev/FAQ.md#linux-there-is-no-sound-with-use_synth-piano
---
 pkgs/applications/audio/sonic-pi/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index b41bea58453c..aeaed8178642 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -2,7 +2,6 @@
 , lib
 , qtbase
 , fetchFromGitHub
-, fftwSinglePrec
 , ruby
 , erlang
 , aubio
@@ -14,14 +13,12 @@
 , boost
 , bash
 , jack2
-, supercollider
+, supercollider-with-sc3-plugins
 , qwt
 }:
 
 let
 
-  supercollider_single_prec = supercollider.override {  fftw = fftwSinglePrec; };
-
   pname = "sonic-pi";
   version = "3.3.1";
   src = fetchFromGitHub {
@@ -62,7 +59,7 @@ mkDerivation rec {
     qwt
     ruby
     aubio
-    supercollider_single_prec
+    supercollider-with-sc3-plugins
     boost
     erlang
     alsa-lib
@@ -122,18 +119,18 @@ mkDerivation rec {
   dontWrapQtApps = true;
   preFixup = ''
     wrapQtApp "$out/bin/sonic-pi" \
-      --prefix PATH : ${lib.makeBinPath [ bash jack2 ruby supercollider erlang] }
+      --prefix PATH : ${lib.makeBinPath [ bash jack2 ruby supercollider-with-sc3-plugins erlang] }
     makeWrapper \
       $out/app/server/ruby/bin/sonic-pi-server.rb \
       $out/bin/sonic-pi-server \
-      --prefix PATH : ${lib.makeBinPath [ bash jack2 ruby supercollider erlang ] }
+      --prefix PATH : ${lib.makeBinPath [ bash jack2 ruby supercollider-with-sc3-plugins erlang ] }
   '';
 
   meta = {
     homepage = "https://sonic-pi.net/";
     description = "Free live coding synth for everyone originally designed to support computing and music lessons within schools";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Phlogistique kamilchm c0deaddict sohalt ];
+    maintainers = with lib.maintainers; [ Phlogistique kamilchm c0deaddict sohalt lilyinstarlight ];
     platforms = lib.platforms.linux;
   };
 }
