From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/35] openjdk: remove failglob
Date: Mon, 25 Oct 2021 13:45:06 +0000
Message-ID: <142860.patch.67b12c2f0975@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/67b12c2f0975df655734f24ba7d7b52f0a908098
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/17.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
index 757fe8f101ed..1e456ebf540f 100644
--- a/pkgs/development/compilers/openjdk/17.nix
+++ b/pkgs/development/compilers/openjdk/17.nix
@@ -99,9 +99,6 @@ let
 
       mv build/*/images/jdk $out/lib/openjdk
 
-      # Remove some broken manpages.
-      rm -rf $out/lib/openjdk/man/ja*
-
       # Mirror some stuff in top-level.
       mkdir -p $out/share
       ln -s $out/lib/openjdk/include $out/include
