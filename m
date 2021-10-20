From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Wed, 20 Oct 2021 01:30:21 +0000
Message-ID: <142277.patch.56b97e0acafd@nixpkgs.nixlore.dev>
In-Reply-To: <142277@nixpkgs.nixlore.dev>
References: <142277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142277/commits/56b97e0acafdd7e68a2f7b35fa894d1fd514c2b6
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/tt-rss/plugin-feediron/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/tt-rss/plugin-feediron/default.nix b/pkgs/servers/tt-rss/plugin-feediron/default.nix
index b7976da2e5e6..58af915c8508 100644
--- a/pkgs/servers/tt-rss/plugin-feediron/default.nix
+++ b/pkgs/servers/tt-rss/plugin-feediron/default.nix
@@ -1,24 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, ... }:
+{ lib, stdenv, fetchFromGitHub, tt-rss }:
 
 stdenv.mkDerivation rec {
   pname = "tt-rss-plugin-feediron";
-  version = "v1.32";
+  version = "1.32";
 
   src = fetchFromGitHub {
     owner = "feediron";
     repo = "ttrss_plugin-feediron";
-    rev = version;
+    rev = "v${version}";
     sha256 = "0a4nq0k0zmgmx7dzz70smhp0yxp7jynk9djz0nnbaa138h8888pr";
   };
 
   installPhase = ''
     mkdir -p $out/feediron
 
-    cp -R bin $out/feediron/bin
-    cp -R filters $out/feediron/filters
-    cp -R preftab $out/feediron/preftab
-    cp -R recipes $out/feediron/recipes
-    cp init.php $out/feediron/init.php
+    cp -r bin filters init.php preftab recipes $out/feediron/
   '';
 
   meta = with lib; {
@@ -32,6 +28,7 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     homepage = "https://github.com/feediron/ttrss_plugin-feediron";
     maintainers = with maintainers; [ milogert ];
-    platforms = platforms.all;
+    inherit (tt-rss.meta) platforms;
+    ;
   };
 }
