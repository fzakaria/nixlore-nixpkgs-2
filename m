From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gperftools: broaden platforms
Date: Sun, 22 Jan 2023 15:21:29 +0000
Message-ID: <212127.patch.aa7627a19f1c@nixpkgs.nixlore.dev>
In-Reply-To: <212127@nixpkgs.nixlore.dev>
References: <212127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212127/commits/aa7627a19f1cc46de098ca0e0c598790908f50a0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for NetBSD, will build for FreeBSD once
https://github.com/NixOS/nixpkgs/pull/211230 is merged, and the README
mentions some amount of Windows support.
---
 pkgs/development/libraries/gperftools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gperftools/default.nix b/pkgs/development/libraries/gperftools/default.nix
index c4f7770ae8c3..002d07cc33b7 100644
--- a/pkgs/development/libraries/gperftools/default.nix
+++ b/pkgs/development/libraries/gperftools/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/gperftools/gperftools";
     description = "Fast, multi-threaded malloc() and nifty performance analysis tools";
-    platforms = with platforms; linux ++ darwin;
+    platforms = platforms.all;
     license = licenses.bsd3;
     maintainers = with maintainers; [ vcunat ];
   };
