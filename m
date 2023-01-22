From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httrack: depend on libiconv unconditionally
Date: Sun, 22 Jan 2023 22:28:04 +0000
Message-ID: <212180.patch.b31162552614@nixpkgs.nixlore.dev>
In-Reply-To: <212180@nixpkgs.nixlore.dev>
References: <212180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212180/commits/b31162552614968eaad5668f35a4d969780e5183
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libiconv is already defined per-platform.  The actual libiconv library
won't be built on platforms like Linux where it doesn't need to be, so
there's no need to maintain a separate platform list here.

Required to build for FreeBSD.
---
 pkgs/tools/backup/httrack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/httrack/default.nix b/pkgs/tools/backup/httrack/default.nix
index a01565c43a0a..8ac3bf740412 100644
--- a/pkgs/tools/backup/httrack/default.nix
+++ b/pkgs/tools/backup/httrack/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "09a0gm67nml86qby1k1gh7rdxamnrnzwr6l9r5iiq94favjs0xrl";
   };
 
-  buildInputs = [ zlib openssl ] ++ lib.optional stdenv.isDarwin libiconv;
+  buildInputs = [ libiconv openssl zlib ];
 
   enableParallelBuilding = true;
 
