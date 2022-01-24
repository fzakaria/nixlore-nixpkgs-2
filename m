From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] audacity: add graphicalTest
Date: Mon, 24 Jan 2022 21:38:20 +0000
Message-ID: <156613.patch.d28eff6e25b3@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/d28eff6e25b37eb4a28798449419fd3e6bc3e055
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/audacity/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
index 0e4afa4af7cf..d6db7256d367 100644
--- a/pkgs/applications/audio/audacity/default.nix
+++ b/pkgs/applications/audio/audacity/default.nix
@@ -50,6 +50,7 @@
 , CoreAudioKit ? null
 , CoreServices ? null
 , wxmac
+, testGraphical
 }:
 
 # TODO
@@ -76,7 +77,7 @@ let
   });
 
 in
-stdenv.mkDerivation rec {
+let self = stdenv.mkDerivation rec {
   pname = "audacity";
   # nixpkgs-update: no auto update
   # Humans too! Let's wait to see how the situation with
@@ -172,6 +173,10 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # Test fails
 
+  passthru.tests = {
+    graphical = testGraphical { package = self; };
+  };
+
   meta = with lib; {
     description = "Sound editor with graphical UI";
     homepage = "https://www.audacityteam.org/";
@@ -179,4 +184,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ lheckemann veprbl ];
     platforms = platforms.unix;
   };
-}
+};
+in self
