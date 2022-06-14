From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwgtk: 0.4 -> 0.6
Date: Tue, 14 Jun 2022 16:59:04 +0000
Message-ID: <177666.patch.ca3c595577ac@nixpkgs.nixlore.dev>
In-Reply-To: <177666@nixpkgs.nixlore.dev>
References: <177666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177666/commits/ca3c595577acfef95b4b5263408fd064509696c3
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/J-Lentz/iwgtk/releases/tag/v0.6
---
 pkgs/tools/networking/iwgtk/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/iwgtk/default.nix b/pkgs/tools/networking/iwgtk/default.nix
index 5c89facd3fa3..1626fe564390 100644
--- a/pkgs/tools/networking/iwgtk/default.nix
+++ b/pkgs/tools/networking/iwgtk/default.nix
@@ -1,21 +1,21 @@
-{ fetchFromGitHub, gtk3, lib, pkg-config, stdenv }:
+{ fetchFromGitHub, gtk4, lib, pkg-config, stdenv }:
 
 stdenv.mkDerivation rec {
   pname = "iwgtk";
-  version = "0.4";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "j-lentz";
     repo = pname;
     rev = "v${version}";
-    sha256 = "129h7vq9b1r9a5c79hk8d06bj8lgzrnhq55x54hqri9c471jjh0s";
+    sha256 = "pIN8ry9b2pt8wegeQt4sKPAdkYiw9/Am0sSuBY1+OVs=";
   };
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ gtk3 ];
+  buildInputs = [ gtk4 ];
 
-  makeFlags = [ "prefix=$(out)" ];
+  makeFlags = [ "DESTDIR=$(out)" "PREFIX=''" ];
 
   meta = with lib; {
     description = "Lightweight, graphical wifi management utility for Linux";
