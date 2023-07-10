From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_016/100]_webkitgtk:_2.40.2_=E2=86=92_2.40.3?=
Date: Mon, 10 Jul 2023 19:03:25 +0000
Message-ID: <242691.patch.937bb4873856@nixpkgs.nixlore.dev>
In-Reply-To: <242691@nixpkgs.nixlore.dev>
References: <242691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242691/commits/937bb487385699a3913fa4ae4ccea8fa84bf48a0
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://webkitgtk.org/2023/06/28/webkitgtk2.40.3-released.html
https://webkitgtk.org/security/WSA-2023-0005.html
https://github.com/WebKit/WebKit/compare/webkitgtk-2.40.2...webkitgtk-2.40.3

CVE-2023-32439

(cherry picked from commit 789c8ea11c5550ccbbb98ae73ebc78f0d8adf2c9)
---
 pkgs/development/libraries/webkitgtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 5407a74ee2ba..35811b8129a6 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -71,7 +71,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "webkitgtk";
-  version = "2.40.2";
+  version = "2.40.3";
   name = "${finalAttrs.pname}-${finalAttrs.version}+abi=${if lib.versionAtLeast gtk3.version "4.0" then "6.0" else "4.${if lib.versions.major libsoup.version == "2" then "0" else "1"}"}";
 
   outputs = [ "out" "dev" "devdoc" ];
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-lomIcNmU2kBu56YygW3N6aO7OV7l80T8s/O4zIp34AA=";
+    hash = "sha256-zAqoP0DbxkwcauQuxrha9L4qnb9STPy5X4mjZ/tQmN0=";
   };
 
   patches = lib.optionals stdenv.isLinux [
