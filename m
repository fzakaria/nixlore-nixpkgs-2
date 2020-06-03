From: "josephtheengineer" <joseph@theengineer.life>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newtonwars: symlink nw to newtonwars
Date: Wed, 03 Jun 2020 22:02:28 +0000
Message-ID: <89446.patch.33b432eb25e8@nixpkgs.nixlore.dev>
In-Reply-To: <89446@nixpkgs.nixlore.dev>
References: <89446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89446/commits/33b432eb25e869d3f0f3d176fe48cfdba2199734
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #89377
---
 pkgs/games/newtonwars/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/newtonwars/default.nix b/pkgs/games/newtonwars/default.nix
index 093f071c7233..bcdec4c2b1f5 100644
--- a/pkgs/games/newtonwars/default.nix
+++ b/pkgs/games/newtonwars/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out/bin $out/share
     cp nw $out/bin
+    ln -s $out/bin/nw $out/bin/newtonwars
     cp font24.raw $out/share
 
     wrapProgram $out/bin/nw \
