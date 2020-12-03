From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opentracker: fix build for libowfat 0.32
Date: Thu, 03 Dec 2020 21:24:11 +0000
Message-ID: <105830.patch.c494e2799966@nixpkgs.nixlore.dev>
In-Reply-To: <105830@nixpkgs.nixlore.dev>
References: <105830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105830/commits/c494e2799966fc678d988e135fa833b2d920445d
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/opentracker/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
index 82480b1ed21d..581560ae78b7 100644
--- a/pkgs/applications/networking/p2p/opentracker/default.nix
+++ b/pkgs/applications/networking/p2p/opentracker/default.nix
@@ -11,6 +11,15 @@ stdenv.mkDerivation {
 
   buildInputs = [ libowfat zlib ];
 
+  postPatch = ''
+    substituteInPlace Makefile --replace \
+      'LIBOWFAT_HEADERS=$(PREFIX)/libowfat' \
+      'LIBOWFAT_HEADERS=${libowfat}/include/libowfat'
+    substituteInPlace Makefile --replace \
+      'LIBOWFAT_LIBRARY=$(PREFIX)/libowfat' \
+      'LIBOWFAT_LIBRARY=${libowfat}/lib'
+  '';
+
   installPhase = ''
     runHook preInstall
     install -D opentracker $out/bin/opentracker
