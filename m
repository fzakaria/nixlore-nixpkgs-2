From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Assign assertion to meta.broken
Date: Sun, 15 Aug 2021 20:21:10 +0000
Message-ID: <134266.patch.594d0501b6a0@nixpkgs.nixlore.dev>
In-Reply-To: <134266@nixpkgs.nixlore.dev>
References: <134266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134266/commits/594d0501b6a02a2300c87b6e8e63fd2f33fbaeed
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ply/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
index af076e937626..44cce6870e97 100644
--- a/pkgs/os-specific/linux/ply/default.nix
+++ b/pkgs/os-specific/linux/ply/default.nix
@@ -1,7 +1,5 @@
 { lib, stdenv, kernel, fetchFromGitHub, autoreconfHook, bison, flex, p7zip, rsync }:
 
-assert kernel != null -> lib.versionAtLeast kernel.version "4.0";
-
 let
   version = "2.1.1";
 in stdenv.mkDerivation {
@@ -38,5 +36,6 @@ in stdenv.mkDerivation {
     homepage = "https://wkz.github.io/ply/";
     license = [ licenses.gpl2 ];
     maintainers = with maintainers; [ mic92 mbbx6spp ];
+    broken = lib.versionAtLeast kernel.version "4.0";
   };
 }
