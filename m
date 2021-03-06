From: "Anton Kindestam" <antonki@kth.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: change meta.platforms to platforms.linux
Date: Sat, 06 Mar 2021 19:12:21 +0000
Message-ID: <115283.patch.ef1593695368@nixpkgs.nixlore.dev>
In-Reply-To: <115283@nixpkgs.nixlore.dev>
References: <115283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115283/commits/ef15936953684c1d7712ccfc09bc5e1c69cdd0a6
X-GitHub-Login: xantoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to build fine now on at least aarch64 (tested on PineBook
Pro), let's try having it on all Linux platforms.
---
 pkgs/applications/audio/audacity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
index c3daee55fc4b..36320a01061f 100644
--- a/pkgs/applications/audio/audacity/default.nix
+++ b/pkgs/applications/audio/audacity/default.nix
@@ -132,6 +132,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.audacityteam.org/";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ lheckemann ];
-    platforms = intersectLists platforms.linux platforms.x86; # fails on ARM
+    platforms = platforms.linux;
   };
 }
