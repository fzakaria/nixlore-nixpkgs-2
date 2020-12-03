From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] opentracker: use makeFlags instead of patching (refactoring)
Date: Thu, 03 Dec 2020 21:24:13 +0000
Message-ID: <105830.patch.717beb92fa7e@nixpkgs.nixlore.dev>
In-Reply-To: <105830@nixpkgs.nixlore.dev>
References: <105830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105830/commits/717beb92fa7e41671d46b3c42b7c369bd282f928
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mic92 (Jörg Thalheim)
---
 pkgs/applications/networking/p2p/opentracker/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
index 8f63f27cf4d2..8beb2f7d3770 100644
--- a/pkgs/applications/networking/p2p/opentracker/default.nix
+++ b/pkgs/applications/networking/p2p/opentracker/default.nix
@@ -11,11 +11,10 @@ stdenv.mkDerivation {
 
   buildInputs = [ libowfat zlib ];
 
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace 'LIBOWFAT_HEADERS=$(PREFIX)/libowfat' 'LIBOWFAT_HEADERS=${libowfat}/include/libowfat' \
-      --replace 'LIBOWFAT_LIBRARY=$(PREFIX)/libowfat' 'LIBOWFAT_LIBRARY=${libowfat}/lib'
-  '';
+  makeFlags = [
+    "LIBOWFAT_HEADERS=${libowfat}/include/libowfat"
+    "LIBOWFAT_LIBRARY=${libowfat}/lib"
+  ];
 
   installPhase = ''
     runHook preInstall
