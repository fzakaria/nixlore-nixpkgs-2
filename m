From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/35] adoptopenjdk-bin: remove failglob
Date: Mon, 25 Oct 2021 13:45:03 +0000
Message-ID: <142860.patch.76404530f674@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/76404530f674a1371a8c80666f49aeb93c76c54d
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
index 39685131edd3..c6246ecb059b 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
@@ -71,9 +71,6 @@ let result = stdenv.mkDerivation rec {
 
     rm -rf $out/demo
 
-    # Remove some broken manpages.
-    rm -rf $out/man/ja*
-
     # Remove embedded freetype to avoid problems like
     # https://github.com/NixOS/nixpkgs/issues/57733
     find "$out" -name 'libfreetype.so*' -delete
