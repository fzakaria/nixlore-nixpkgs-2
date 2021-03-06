From: "Anton Kindestam" <antonki@kth.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyxt: change meta.platforms to platforms.all
Date: Sat, 06 Mar 2021 06:21:54 +0000
Message-ID: <115232.patch.18b479e78249@nixpkgs.nixlore.dev>
In-Reply-To: <115232@nixpkgs.nixlore.dev>
References: <115232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115232/commits/18b479e7824937c91d24b7921802253c61262223
X-GitHub-Login: xantoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds and works fine on at least aarch64 (tested on a PineBook
Pro), so I figure the arbitrary platform limitation ought to be
lifted.
---
 pkgs/applications/networking/browsers/nyxt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index 861b5a15ee06..1f8cb7464651 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation rec {
     homepage = "https://nyxt.atlas.engineer";
     license = licenses.bsd3;
     maintainers = with maintainers; [ lewo ];
-    platforms = [ "x86_64-linux" ];
+    platforms = platforms.all;
   };
 }
