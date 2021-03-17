From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xa: fix typo in derivation
Date: Wed, 17 Mar 2021 11:07:29 +0000
Message-ID: <116611.patch.d5f718876af8@nixpkgs.nixlore.dev>
In-Reply-To: <116611@nixpkgs.nixlore.dev>
References: <116611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116611/commits/d5f718876af86229bf2bae7d9ae2137e7389a8bb
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/xa/xa.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/xa/xa.nix b/pkgs/development/compilers/xa/xa.nix
index 163b0bba513b..bc95e42f3e72 100644
--- a/pkgs/development/compilers/xa/xa.nix
+++ b/pkgs/development/compilers/xa/xa.nix
@@ -15,13 +15,12 @@ stdenv.mkDerivation rec {
   dontConfigure = true;
 
   postPatch = ''
-    substitueInPlace \
+    substituteInPlace Makefile \
       --replace "DESTDIR" "PREFIX" \
       --replace "CC = gcc" "CC = cc" \
       --replace "LDD = gcc" "LDD = ld" \
       --replace "CFLAGS = -O2" "CFLAGS ?=" \
       --replace "LDFLAGS = -lc" "LDFLAGS ?= -lc" \
-      Makefile
   '';
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
