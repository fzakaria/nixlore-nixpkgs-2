From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libschrift: fix build on darwin
Date: Fri, 29 Jan 2021 11:40:26 +0000
Message-ID: <111152.patch.9102e70bb8a8@nixpkgs.nixlore.dev>
In-Reply-To: <111152@nixpkgs.nixlore.dev>
References: <111152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111152/commits/9102e70bb8a843c0b42d62123c96a66954962f2e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin unsigned long int != uint_fast32_t:
https://opensource.apple.com/source/Libc/Libc-1439.40.11/include/_types/_uint32_t.h.auto.html

Thus the build fails as SFT_Glyph is defined as unsigned long, but
schrift.c uses uint_fast32_t everywhere instead of SFT_Glyph. We fix
this by adjusting the int type in the header which should be fine for
now.

This patch is technically not required for Linux, but it doesn't hurt
either as unsigned long == uint_fast32_t.
---
 pkgs/development/libraries/libschrift/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libschrift/default.nix b/pkgs/development/libraries/libschrift/default.nix
index 2601cc120a7e..96b8c7ac2e57 100644
--- a/pkgs/development/libraries/libschrift/default.nix
+++ b/pkgs/development/libraries/libschrift/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "libschrift";
@@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "13qrplsi2a53s84giwnzqmn0zbslyaagvjn89wsn9fd90m2v2bs1";
   };
 
+  # fix a compilation failure related to darwin integers, remove at next release
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/tomolt/libschrift/commit/1b1292f2cf4b582d66b2f6c87105997391f9fa08.patch";
+      sha256 = "076l3n28famgi74nr5bz47yn192bm76p8c8558fm5zj5c21pcfsv";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace config.mk \
       --replace "PREFIX = /usr/local" "PREFIX = $out"
