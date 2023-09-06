From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager_dmenu: fix missing dependency on procps
Date: Wed, 06 Sep 2023 09:20:03 +0000
Message-ID: <253600.patch.3ee009942c6d@nixpkgs.nixlore.dev>
In-Reply-To: <253600@nixpkgs.nixlore.dev>
References: <253600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253600/commits/3ee009942c6d6355709065b5d46f41b663dbbf11
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/networkmanager/dmenu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/dmenu/default.nix b/pkgs/tools/networking/networkmanager/dmenu/default.nix
index 8bf9af1ffbf9..d64985adbce2 100644
--- a/pkgs/tools/networking/networkmanager/dmenu/default.nix
+++ b/pkgs/tools/networking/networkmanager/dmenu/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, glib, fetchFromGitHub, networkmanager, python3Packages
-, gobject-introspection }:
+, gobject-introspection, procps }:
 
 let inherit (python3Packages) python pygobject3;
 in stdenv.mkDerivation rec {
@@ -14,7 +14,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ gobject-introspection ];
-  buildInputs = [ glib python pygobject3 networkmanager python3Packages.wrapPython ];
+  buildInputs = [ glib python pygobject3 networkmanager python3Packages.wrapPython procps ];
 
   dontBuild = true;
 
