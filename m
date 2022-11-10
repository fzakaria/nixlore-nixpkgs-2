From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] radare2: drop unused useFlag and fix cross compilation
Date: Thu, 10 Nov 2022 22:01:58 +0000
Message-ID: <200595.patch.62314d216973@nixpkgs.nixlore.dev>
In-Reply-To: <200595@nixpkgs.nixlore.dev>
References: <200595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200595/commits/62314d2169731828284e23b449f4fd6e635a7619
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
---
 pkgs/development/tools/analysis/radare2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index ef1112a80878..cd03eb0bab80 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -25,7 +25,6 @@
 , capstone
 , useX11 ? false
 , rubyBindings ? false
-, pythonBindings ? true
 , luaBindings ? false
 }:
 
@@ -81,7 +80,9 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  nativeBuildInputs = [ pkg-config meson ninja ];
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config meson ninja python3 ];
   buildInputs = [
     capstone
     file
@@ -92,7 +93,6 @@ stdenv.mkDerivation rec {
     zlib
     openssl
     libuv
-    python3
     lz4
   ] ++ lib.optionals useX11 [ gtkdialog vte gtk2 ]
     ++ lib.optionals rubyBindings [ ruby ]
