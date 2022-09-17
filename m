From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayout: mark as unsupported rather than broken on darwin
Date: Sat, 17 Sep 2022 04:39:23 +0000
Message-ID: <191607.patch.4a48f8e21a1b@nixpkgs.nixlore.dev>
In-Reply-To: <191607@nixpkgs.nixlore.dev>
References: <191607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191607/commits/4a48f8e21a1b7cb6a08db331c1ed6fd65cceced9
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wayout/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/wayland/wayout/default.nix b/pkgs/tools/wayland/wayout/default.nix
index bf949cfc0549..041c3dfe8cce 100644
--- a/pkgs/tools/wayland/wayout/default.nix
+++ b/pkgs/tools/wayland/wayout/default.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://git.sr.ht/~shinyzenith/wayout";
     license = licenses.bsd2;
     maintainers = with maintainers; [ onny ];
-    broken = stdenv.isDarwin; # Build failed on Darwin
+    platforms = platforms.linux;
   };
 
 }
