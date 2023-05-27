From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lowdown: move so version into variable
Date: Sat, 27 May 2023 09:10:48 +0000
Message-ID: <234389.patch.e5d60bf09b5f@nixpkgs.nixlore.dev>
In-Reply-To: <234389@nixpkgs.nixlore.dev>
References: <234389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234389/commits/e5d60bf09b5ffa83fa83a27b1109627221c3d36c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index 9577fa2e5c04..6064f6ddc96c 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -49,11 +49,12 @@ stdenv.mkDerivation rec {
   postInstall =
     let
       inherit (stdenv.hostPlatform.extensions) sharedLibrary;
+      soVersion = "2";
     in
 
     lib.optionalString (enableShared && stdenv.isDarwin) ''
-      darwinDylib="$lib/lib/liblowdown.2.dylib"
-      mv "$lib/lib/liblowdown.so.2" "$darwinDylib"
+      darwinDylib="$lib/lib/liblowdown.${soVersion}.dylib"
+      mv "$lib/lib/liblowdown.so.${soVersion}" "$darwinDylib"
 
       # Make sure we are re-creating a symbolic link here
       test -L "$lib/lib/liblowdown.so"
