From: "bhpdt" <no-reply@pdt-partners.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woff2: use canonical prefixes
Date: Mon, 16 Nov 2020 23:46:58 +0000
Message-ID: <104007.patch.c2d85c30ae31@nixpkgs.nixlore.dev>
In-Reply-To: <104007@nixpkgs.nixlore.dev>
References: <104007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104007/commits/c2d85c30ae31f9f0d8fb1df15678257047baf4a6
X-GitHub-Login: bhpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building with a native stdenv, which wraps CC, we need to resolve nix store
symlinks when building woff2.
---
 pkgs/development/web/woff2/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/woff2/default.nix b/pkgs/development/web/woff2/default.nix
index ff0484547fc2..d770fb627536 100644
--- a/pkgs/development/web/woff2/default.nix
+++ b/pkgs/development/web/woff2/default.nix
@@ -18,8 +18,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkgconfig ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ]
-    ++ stdenv.lib.optional static "-DCMAKE_SKIP_RPATH:BOOL=TRUE";
+  cmakeFlags = [
+    "-DCANONICAL_PREFIXES=ON"
+    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
+  ] ++ stdenv.lib.optional static "-DCMAKE_SKIP_RPATH:BOOL=TRUE";
 
   propagatedBuildInputs = [ brotli ];
 
