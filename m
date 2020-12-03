From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opentracker: combine calls to substituteInPlace (refactoring)
Date: Thu, 03 Dec 2020 21:24:12 +0000
Message-ID: <105830.patch.3e27c4662a95@nixpkgs.nixlore.dev>
In-Reply-To: <105830@nixpkgs.nixlore.dev>
References: <105830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105830/commits/3e27c4662a9508ad7a9173f2c0af9dcf21a1c922
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/p2p/opentracker/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
index 581560ae78b7..8f63f27cf4d2 100644
--- a/pkgs/applications/networking/p2p/opentracker/default.nix
+++ b/pkgs/applications/networking/p2p/opentracker/default.nix
@@ -12,12 +12,9 @@ stdenv.mkDerivation {
   buildInputs = [ libowfat zlib ];
 
   postPatch = ''
-    substituteInPlace Makefile --replace \
-      'LIBOWFAT_HEADERS=$(PREFIX)/libowfat' \
-      'LIBOWFAT_HEADERS=${libowfat}/include/libowfat'
-    substituteInPlace Makefile --replace \
-      'LIBOWFAT_LIBRARY=$(PREFIX)/libowfat' \
-      'LIBOWFAT_LIBRARY=${libowfat}/lib'
+    substituteInPlace Makefile \
+      --replace 'LIBOWFAT_HEADERS=$(PREFIX)/libowfat' 'LIBOWFAT_HEADERS=${libowfat}/include/libowfat' \
+      --replace 'LIBOWFAT_LIBRARY=$(PREFIX)/libowfat' 'LIBOWFAT_LIBRARY=${libowfat}/lib'
   '';
 
   installPhase = ''
