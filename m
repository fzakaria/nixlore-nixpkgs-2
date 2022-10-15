From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyuv: enable on darwin
Date: Sat, 15 Oct 2022 16:09:31 +0000
Message-ID: <196160.patch.b036956edffe@nixpkgs.nixlore.dev>
In-Reply-To: <196160@nixpkgs.nixlore.dev>
References: <196160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196160/commits/b036956edffe329fa98a17dd9160cd28f70eb089
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libyuv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libyuv/default.nix b/pkgs/development/libraries/libyuv/default.nix
index ac69ab8dacc0..ddb208f29161 100644
--- a/pkgs/development/libraries/libyuv/default.nix
+++ b/pkgs/development/libraries/libyuv/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchgit
 , cmake
-, libjpeg
+, openjpeg
 }:
 
 stdenv.mkDerivation rec {
@@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
   # NEON does not work on aarch64, we disable it
   cmakeFlags = lib.optionals stdenv.isAarch64 ["-DCMAKE_CXX_FLAGS=-DLIBYUV_DISABLE_NEON"];
 
-  buildInputs = [ libjpeg ];
+  buildInputs = [ openjpeg ];
 
   meta = with lib; {
     homepage = "https://chromium.googlesource.com/libyuv/libyuv";
     description = "Open source project that includes YUV scaling and conversion functionality";
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ leixb ];
     license = licenses.bsd3;
   };
