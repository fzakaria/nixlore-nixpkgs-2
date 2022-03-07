From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tuxpaint: enable parallel building
Date: Mon, 07 Mar 2022 17:12:06 +0000
Message-ID: <163179.patch.2f3eaf2d7390@nixpkgs.nixlore.dev>
In-Reply-To: <163179@nixpkgs.nixlore.dev>
References: <163179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163179/commits/2f3eaf2d7390e224e71320eb9db1a2203bc01cfa
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j48.
---
 pkgs/games/tuxpaint/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/tuxpaint/default.nix b/pkgs/games/tuxpaint/default.nix
index 0860e2b3be25..638fa170f50f 100644
--- a/pkgs/games/tuxpaint/default.nix
+++ b/pkgs/games/tuxpaint/default.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
     rm -rf $out/share/tuxpaint/stamps/military
   '';
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "Open Source Drawing Software for Children";
     homepage = "http://www.tuxpaint.org/";
