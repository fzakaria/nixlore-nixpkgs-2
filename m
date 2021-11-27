From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] libopenmpt: doCheck only if canExecute
Date: Sat, 27 Nov 2021 02:38:01 +0000
Message-ID: <147559.patch.38c09c61710e@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559/commits/38c09c61710eb7b26243c25974ec531f35ccaf14
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And optional -> optionals style for libpulseaudio

(cherry picked from commit 3e2f83136073490aa7ca188586cbe515604e919e)
---
 pkgs/development/libraries/audio/libopenmpt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/audio/libopenmpt/default.nix b/pkgs/development/libraries/audio/libopenmpt/default.nix
index ec8c36c657fe..9b5839d1d122 100644
--- a/pkgs/development/libraries/audio/libopenmpt/default.nix
+++ b/pkgs/development/libraries/audio/libopenmpt/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = lib.optional (!usePulseAudio) "--without-pulseaudio";
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   postFixup = ''
     moveToOutput share/doc $dev
