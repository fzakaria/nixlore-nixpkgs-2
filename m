From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ecwolf: better code style for meta.broken
Date: Fri, 27 Jan 2023 00:54:47 +0000
Message-ID: <212871.patch.8e657571279e@nixpkgs.nixlore.dev>
In-Reply-To: <212871@nixpkgs.nixlore.dev>
References: <212871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212871/commits/8e657571279e951ea2c67028318defbb0f83bbd6
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #211602 was merged, @SuperSandro2000 suggested some code style
changes for meta.broken. The suggestions were “broken usually goes last
in meta. That it was first was a mistake from a treewide change. Also a
short comment why is usually very helpful for people on that platform.”
[1]. This commit implements those suggestions.

[1]: <https://github.com/NixOS/nixpkgs/pull/211602#discussion_r1085436433>
---
 pkgs/games/ecwolf/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
index 505c76f38f94..eb5863ca9df6 100644
--- a/pkgs/games/ecwolf/default.nix
+++ b/pkgs/games/ecwolf/default.nix
@@ -61,11 +61,13 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Enhanched SDL-based port of Wolfenstein 3D for various platforms";
     homepage = "https://maniacsvault.net/ecwolf/";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ sander ];
     platforms = platforms.all;
+
+    # On Darwin, the linker fails to find a bunch of symbols.
+    broken = stdenv.isDarwin;
   };
 }
