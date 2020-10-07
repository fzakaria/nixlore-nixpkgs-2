From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gamehub:fix CI
Date: Wed, 07 Oct 2020 14:03:55 +0000
Message-ID: <99957.patch.0ed0d1bb04cd@nixpkgs.nixlore.dev>
In-Reply-To: <99957@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957/commits/0ed0d1bb04cde1f32af426f398d19f11dd415854
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gamehub/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
index c9dd6c5f2549..48c3fd65ec32 100644
--- a/pkgs/games/gamehub/default.nix
+++ b/pkgs/games/gamehub/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, lib
 , fetchFromGitHub
 , meson
 , ninja
@@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
     libmanette
     libXtst
   ];
-  meta = with stdenv.lib;{
+  meta = with lib;{
     description = "All your games in one place";
     homepage = "https://tkashkin.tk/projects/gamehub/";
     mantainers = with mantainers;[ pasqui23 ];
