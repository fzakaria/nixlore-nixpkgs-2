From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portaudio: fix cross-compilation
Date: Thu, 02 Jun 2022 20:11:38 +0000
Message-ID: <175996.patch.9b9134f3a42a@nixpkgs.nixlore.dev>
In-Reply-To: <175996@nixpkgs.nixlore.dev>
References: <175996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175996/commits/9b9134f3a42a78b1c6b95bae238dee19341b417d
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't _feel_ right, but it *does* compile :).
---
 pkgs/development/libraries/portaudio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index c1c76a900175..d75d20eb62ec 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , alsa-lib
 , pkg-config
+, binutils
 , AudioUnit
 , AudioToolbox
 , CoreAudio
@@ -18,6 +19,8 @@ stdenv.mkDerivation rec {
     sha256 = "1vrdrd42jsnffh6rq8ap2c6fr4g9fcld89z649fs06bwqx1bzvs7";
   };
 
+  strictDeps = true;
+  depsBuildBuild = [ binutils ];
   nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optional (!stdenv.isDarwin) alsa-lib;
 
