From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: fix darwin build
Date: Mon, 14 Sep 2020 00:37:04 +0000
Message-ID: <97943.patch.b208b32e9117@nixpkgs.nixlore.dev>
In-Reply-To: <97943@nixpkgs.nixlore.dev>
References: <97943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97943/commits/b208b32e91176bb4d89ed20cf52839dbafb533cf
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index 09d2f6aac1a5..f99dfa5a16bf 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -10,6 +10,8 @@
 , AppKit
 , Security
 , withStableFeatures ? true
+, zlib
+, xcbuild
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,11 +27,14 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "15kvl490abxdv6706zs7pv0q5fhghmdvlfbn19037sldkcsfl86b";
 
-  nativeBuildInputs = [ pkg-config ]
+  nativeBuildInputs = [
+    pkg-config
+    xcbuild # The cc crate attempts to run xcbuild.
+  ]
     ++ lib.optionals (withStableFeatures && stdenv.isLinux) [ python3 ];
 
-  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [ libiconv Security ]
+  buildInputs =  lib.optionals stdenv.isLinux [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [ libiconv Security zlib openssl ]
     ++ lib.optionals (withStableFeatures && stdenv.isLinux) [ xorg.libX11 ]
     ++ lib.optionals (withStableFeatures && stdenv.isDarwin) [ AppKit ];
 
