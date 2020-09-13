From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gambatte: Fix compilation issue by adding alsa dependency
Date: Sun, 13 Sep 2020 21:49:31 +0000
Message-ID: <97936.patch.cf562c37159c@nixpkgs.nixlore.dev>
In-Reply-To: <97936@nixpkgs.nixlore.dev>
References: <97936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97936/commits/cf562c37159cd36a3ed83ad2a1ec584b01479290
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gambatte/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/gambatte/default.nix b/pkgs/games/gambatte/default.nix
index ac099e21d56f..f8714ab3d49e 100644
--- a/pkgs/games/gambatte/default.nix
+++ b/pkgs/games/gambatte/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, scons, qt4 }:
+{ stdenv, fetchFromGitHub, scons, qt4, alsaLib }:
 
 stdenv.mkDerivation {
   pname = "gambatte";
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     sha256 = "1arv4zkh3fhrghsykl4blazc9diw09m44pyff1059z5b98smxy3v";
   };
 
-  buildInputs = [ scons qt4 ];
+  buildInputs = [ scons qt4 alsaLib ];
 
   patches = [ ./fix-scons-paths.patch ];
 
