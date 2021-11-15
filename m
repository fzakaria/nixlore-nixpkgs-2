From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: remove enableTools option as it was removed from wesnoth
Date: Mon, 15 Nov 2021 09:07:04 +0000
Message-ID: <146102.patch.8c2acce1d64f@nixpkgs.nixlore.dev>
In-Reply-To: <146102@nixpkgs.nixlore.dev>
References: <146102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146102/commits/8c2acce1d64f97f49147784c638b506951a935e0
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wesnoth/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index 265b193193e8..fa6b8cb631fc 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -1,7 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, SDL2, SDL2_image, SDL2_mixer, SDL2_net, SDL2_ttf
 , pango, gettext, boost, libvorbis, fribidi, dbus, libpng, pcre, openssl, icu
 , Cocoa, Foundation
-, enableTools ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -21,8 +20,6 @@ stdenv.mkDerivation rec {
                   libvorbis fribidi dbus libpng pcre openssl icu ]
                 ++ lib.optionals stdenv.isDarwin [ Cocoa Foundation];
 
-  cmakeFlags = [ "-DENABLE_TOOLS=${if enableTools then "ON" else "OFF"}" ];
-
   meta = with lib; {
     description = "The Battle for Wesnoth, a free, turn-based strategy game with a fantasy theme";
     longDescription = ''
