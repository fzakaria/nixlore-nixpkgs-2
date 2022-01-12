From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xlibswrapper
Date: Wed, 12 Jan 2022 01:10:50 +0000
Message-ID: <154691.patch.a677240d9267@nixpkgs.nixlore.dev>
In-Reply-To: <154691@nixpkgs.nixlore.dev>
References: <154691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154691/commits/a677240d92673629b9b1e6a4706e448d4a3c5c9e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/craftos-pc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/craftos-pc/default.nix b/pkgs/misc/emulators/craftos-pc/default.nix
index b7ef1056e4b3..82aa9c85ca68 100644
--- a/pkgs/misc/emulators/craftos-pc/default.nix
+++ b/pkgs/misc/emulators/craftos-pc/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, poco, openssl, SDL2, SDL2_mixer, ncurses, libpng
-, libharu, ApplicationServices, pngpp, libX11, Cocoa }:
+, libharu, ApplicationServices, pngpp, libX11, Cocoa, xlibsWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "craftos-pc";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  buildInputs = [ poco openssl SDL2 SDL2_mixer ncurses libpng libharu pngpp libX11 ]
+  buildInputs = [ poco openssl SDL2 SDL2_mixer ncurses libpng libharu pngpp libX11 xlibsWrapper ]
      ++ lib.optionals stdenv.isDarwin [ ApplicationServices Cocoa ];
 
   preBuild = ''
