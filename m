From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cava: add SDL2 library during build cava 0.9.1 now supports SDL2 output
Date: Fri, 18 Aug 2023 10:26:14 +0000
Message-ID: <249930.patch.ec1a115d5ca7@nixpkgs.nixlore.dev>
In-Reply-To: <249930@nixpkgs.nixlore.dev>
References: <249930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249930/commits/ec1a115d5ca7d2a4dbbc6c831c368a316e29214b
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index 87d1b3ba9d8b..eb0c765d2d3c 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -8,6 +8,8 @@
 , libpulseaudio
 , ncurses
 , pkgconf
+, SDL2
+, withSDL2 ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -27,7 +29,7 @@ stdenv.mkDerivation rec {
     libpulseaudio
     ncurses
     iniparser
-  ];
+  ]++ lib.optional withSDL2 SDL2;
 
   nativeBuildInputs = [
     autoreconfHook
