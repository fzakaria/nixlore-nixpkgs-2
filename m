From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] oneko: use mkDerivation new style recursion (#119942)
Date: Wed, 04 May 2022 14:49:25 +0000
Message-ID: <171540.patch.95e27da19e70@nixpkgs.nixlore.dev>
In-Reply-To: <171540@nixpkgs.nixlore.dev>
References: <171540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171540/commits/95e27da19e70bed40ae19b878e034fe6746e7cd7
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/oneko/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/oneko/default.nix b/pkgs/applications/misc/oneko/default.nix
index e8399aeb098f..38b3b0c84406 100644
--- a/pkgs/applications/misc/oneko/default.nix
+++ b/pkgs/applications/misc/oneko/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchFromGitHub, imake, gccmakedep, xlibsWrapper }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (final: {
   version_name = "1.2.hanami.6";
   version = "1.2.6";
   pname = "oneko";
   src = fetchFromGitHub {
     owner = "IreneKnapp";
     repo = "oneko";
-    rev = version_name;
+    rev = final.version_name;
     sha256 = "0vx12v5fm8ar3f1g6jbpmd3b1q652d32nc67ahkf28djbqjgcbnc";
   };
   nativeBuildInputs = [ imake gccmakedep ];
@@ -29,4 +29,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ xaverdh irenes ];
     platforms = platforms.unix;
   };
-}
+})
