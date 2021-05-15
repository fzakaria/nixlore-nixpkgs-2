From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frotz: fix darwin build
Date: Sat, 15 May 2021 12:19:42 +0000
Message-ID: <123102.patch.5ed1f1f2a639@nixpkgs.nixlore.dev>
In-Reply-To: <123102@nixpkgs.nixlore.dev>
References: <123102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123102/commits/5ed1f1f2a639aec8748ef560f48b422dc301c6c6
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frotz/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/frotz/default.nix b/pkgs/games/frotz/default.nix
index 2e90176be7e6..9b5256fc1c72 100644
--- a/pkgs/games/frotz/default.nix
+++ b/pkgs/games/frotz/default.nix
@@ -5,6 +5,8 @@
 , libsndfile
 , libvorbis
 , ncurses
+, which
+, pkg-config
 , lib, stdenv }:
 
 stdenv.mkDerivation rec {
@@ -19,6 +21,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xVC/iE71W/Wdy5aPGH9DtcVAHWCcg3HkEA3iDV6OYUo=";
   };
 
+  nativeBuildInputs = [ which pkg-config ];
   buildInputs = [ libao libmodplug libsamplerate libsndfile libvorbis ncurses ];
   preBuild = ''
     makeFlagsArray+=(
