From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ragelStable: unbreak on darwin
Date: Wed, 03 Aug 2022 14:42:51 +0000
Message-ID: <185023.patch.68a465581102@nixpkgs.nixlore.dev>
In-Reply-To: <185023@nixpkgs.nixlore.dev>
References: <185023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185023/commits/68a4655811021612549672a67a5afc48d22e04d0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/ragel/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index e4a4ab162fa4..81d7d9f0b35e 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -3,7 +3,7 @@
 }:
 
 let
-  generic = { version, sha256, license }:
+  generic = { version, sha256, broken ? false, license }:
     stdenv.mkDerivation rec {
       pname = "ragel";
       inherit version;
@@ -26,10 +26,9 @@ let
       doCheck = true;
 
       meta = with lib; {
-        broken = stdenv.isDarwin;
         homepage = "https://www.colm.net/open-source/ragel/";
         description = "State machine compiler";
-        inherit license;
+        inherit broken license;
         platforms = platforms.unix;
         maintainers = with maintainers; [ pSub ];
       };
@@ -48,5 +47,6 @@ in
     version = "7.0.0.12";
     sha256 = "0x3si355lv6q051lgpg8bpclpiq5brpri5lv3p8kk2qhzfbyz69r";
     license = lib.licenses.mit;
+    broken = stdenv.isDarwin;
   };
 }
