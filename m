From: "Antoine Fontaine" <antoine.fontaine@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unvanquished: 0.52.1 -> 0.53.1
Date: Sun, 28 Aug 2022 10:20:03 +0000
Message-ID: <188599.patch.29993c09b0ce@nixpkgs.nixlore.dev>
In-Reply-To: <188599@nixpkgs.nixlore.dev>
References: <188599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188599/commits/29993c09b0ce33118796fbef72187349abea719e
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
0.53.0 https://unvanquished.net/unvanquished-0-53-beta-what-a-milestone/
0.53.1 https://unvanquished.net/unvanquished-0-53-1-and-launcher-0-2-0-quick-fix-and-dark-magic/
---
 pkgs/games/unvanquished/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
index 191d8c218070..a22d23010b52 100644
--- a/pkgs/games/unvanquished/default.nix
+++ b/pkgs/games/unvanquished/default.nix
@@ -6,15 +6,15 @@
 }:
 
 let
-  version = "0.52.1";
-  binary-deps-version = "5";
+  version = "0.53.1";
+  binary-deps-version = "6";
 
   src = fetchFromGitHub {
     owner = "Unvanquished";
     repo = "Unvanquished";
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "1fiqn9f6nsh4cfjy7gfsv950hphwi9ca0ddgsjvn77g7yc0arp6c";
+    sha256 = "sha256-AWXuPXOhhPfdDrcyZF5o7uBnieSCGhwCzOYN8MjgTl8=";
   };
 
   unvanquished-binary-deps = stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ let
     version = binary-deps-version;
     src = fetchzip {
       url = "https://dl.unvanquished.net/deps/linux64-${version}.tar.bz2";
-      sha256 = "08bpyavbh5lmyprvqqi59gnm8s1fjmlk9f1785wlv7f52d9f9z1p";
+      sha256 = "sha256-ERfg89oTf9JTtv/qRnTRIzFP+zMpHT8W4WAIxqogy9E=";
     };
     dontPatchELF = true;
     preFixup = ''
@@ -81,7 +81,7 @@ let
     pname = "unvanquished-assets";
     inherit version src;
 
-    outputHash = "sha256:084jdisb48xyk9agjifn0nlnsdnjgg32si8zd1khsywd0kffplzx";
+    outputHash = "sha256-+mO4HQwFfy7SeGrN4R52KOr/uNQXkHMvYir3k0l5rDo=";
     outputHashMode = "recursive";
     nativeBuildInputs = [ aria2 cacert ];
     buildCommand = "bash $src/download-paks --cache=$(pwd) --version=${version} $out";
@@ -99,6 +99,7 @@ in stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake unvanquished-binary-deps copyDesktopItems ];
+
   buildInputs = [
     gmp
     libGL
