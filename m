From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ecwolf: fix GTK game selector
Date: Fri, 27 Jan 2023 00:54:48 +0000
Message-ID: <212871.patch.52ce28bd7a74@nixpkgs.nixlore.dev>
In-Reply-To: <212871@nixpkgs.nixlore.dev>
References: <212871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212871/commits/52ce28bd7a7447df7097e6ebfd3e5478e390b3f5
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ECWolf 1.3.3 has an optional dependency on GTK2 for its GTK IWAD
selector. ECWolf 1.4.0 uses GTK3 instead of GTK2 for the GTK IWAD
selector [1]. d0d65badfcb (ecwolf: 1.3.3 -> 1.4.0, 2023-01-19) should
have replaced the gtk2 build input with gtk3, but it didn’t [2]. This
commit fixes that mistake.

[1]: <https://bitbucket.org/ecwolf/ecwolf/commits/587d145ae9f7aa3734493472ab6edb84032c3902>
[2]: <https://github.com/NixOS/nixpkgs/pull/211602#discussion_r1086152074>
---
 pkgs/games/ecwolf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
index eb5863ca9df6..54176bae48d5 100644
--- a/pkgs/games/ecwolf/default.nix
+++ b/pkgs/games/ecwolf/default.nix
@@ -11,7 +11,7 @@
 , SDL2
 , SDL2_net
 , SDL2_mixer
-, gtk2
+, gtk3
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake copyDesktopItems pkg-config ];
-  buildInputs = [ zlib bzip2 libjpeg SDL2 SDL2_net SDL2_mixer gtk2 ];
+  buildInputs = [ zlib bzip2 libjpeg SDL2 SDL2_net SDL2_mixer gtk3 ];
 
   desktopItems = [
     (makeDesktopItem {
