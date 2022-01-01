From: "Jan Stranik" <jan@stranik.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mod_fastcgi: fix broken package
Date: Sat, 01 Jan 2022 16:52:25 +0000
Message-ID: <153086.patch.26a2afad9a62@nixpkgs.nixlore.dev>
In-Reply-To: <153086@nixpkgs.nixlore.dev>
References: <153086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153086/commits/26a2afad9a626f388f1c68753a0ace07c2136994
X-GitHub-Login: jstranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is not needed anymore. The patch seem to be alreayd integrated to
upsteram sources.
---
 pkgs/servers/http/apache-modules/mod_fastcgi/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
index 86c9ad6c00dc..11f8c82be715 100644
--- a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
@@ -18,8 +18,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-ovir59kCjKkgbraX23nsmzlMzGdeNTyj3MQd8cgvLsg=";
   };
 
-  patches = [ apache-24-patch ];
-
   buildInputs = [ apacheHttpd ];
 
   preBuild = ''
@@ -43,6 +41,5 @@ stdenv.mkDerivation rec {
     '';
 
     platforms = lib.platforms.linux;
-    broken = true; # patch 'compile-against-apache24.diff' no longer works
   };
 }
