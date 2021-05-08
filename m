From: "fricklerhandwerk" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeciv: build with `gtk` when `gtkClient = true`
Date: Sat, 08 May 2021 00:10:38 +0000
Message-ID: <122134.patch.10f9d7d2e960@nixpkgs.nixlore.dev>
In-Reply-To: <122134@nixpkgs.nixlore.dev>
References: <122134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122134/commits/10f9d7d2e960836a963e0ce4c8388f4e2c88b0a9
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the configure flag was missing, and now the `freeciv-gtk3` binary will
be produced.
---
 pkgs/games/freeciv/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
index 58e91a44842c..bef50d807c70 100644
--- a/pkgs/games/freeciv/default.nix
+++ b/pkgs/games/freeciv/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, lua5_3, pkg-config, python3
 , zlib, bzip2, curl, xz, gettext, libiconv
 , sdlClient ? true, SDL, SDL_mixer, SDL_image, SDL_ttf, SDL_gfx, freetype, fluidsynth
-, gtkClient ? false, gtk3
+, gtkClient ? stdenv.isLinux, gtk3
 , qtClient ? false, qt5
 , server ? true, readline
 , enableSqlite ? true, sqlite
@@ -46,6 +46,7 @@ in stdenv.mkDerivation rec {
       "--enable-client=qt"
       "--with-qt5-includes=${qt5.qtbase.dev}/include"
     ]
+    ++ optionals gtkClient [ "--enable-client=gtk3.22" ]
     ++ optional enableSqlite "--enable-fcdb=sqlite3"
     ++ optional (!gtkClient) "--enable-fcmp=cli"
     ++ optional (!server)    "--disable-server";
