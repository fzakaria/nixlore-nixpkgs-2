From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foma: fix cross-compilation
Date: Wed, 06 Jul 2022 20:02:54 +0000
Message-ID: <180386.patch.337a8031fe18@nixpkgs.nixlore.dev>
In-Reply-To: <180386@nixpkgs.nixlore.dev>
References: <180386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180386/commits/337a8031fe180599ff8bb00644ae75d711600f82
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/foma/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/foma/default.nix b/pkgs/tools/misc/foma/default.nix
index ea229b20445f..5d82f699e7d8 100644
--- a/pkgs/tools/misc/foma/default.nix
+++ b/pkgs/tools/misc/foma/default.nix
@@ -11,20 +11,23 @@ stdenv.mkDerivation rec {
     sha256 = "1vf01l18j8cksnavbabcckp9gg692w6v5lg81xrzv6f5v14zp4nr";
   };
 
-  sourceRoot = "source/foma";
+  sourceRoot = "${src.name}/foma";
 
   nativeBuildInputs = [ flex bison ]
     ++ lib.optional stdenv.isDarwin darwin.cctools;
   buildInputs = [ zlib readline ];
 
   makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
+    "CC:=$(CC)"
+    "RANLIB:=$(RANLIB)"
+    "prefix=$(out)"
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    "AR:=$(AR)" # libtool is used for darwin
   ];
 
   patchPhase = ''
     substituteInPlace Makefile \
-      --replace '-ltermcap' ' ' \
-      --replace '/usr/local' '$(out)'
+      --replace '-ltermcap' ' '
   '';
 
   meta = with lib; {
