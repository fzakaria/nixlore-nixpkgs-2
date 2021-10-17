From: "Alexander Sosedkin" <monk@unboiled.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinycc: simplify specifying cc/ar
Date: Sun, 17 Oct 2021 14:17:13 +0000
Message-ID: <141999.patch.8eeae5320e74@nixpkgs.nixlore.dev>
In-Reply-To: <141999@nixpkgs.nixlore.dev>
References: <141999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141999/commits/8eeae5320e741d55ec1b891853fa48419e3a5a26
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/development/compilers/tinycc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
index 90cd702de92a..b46dee899a33 100644
--- a/pkgs/development/compilers/tinycc/default.nix
+++ b/pkgs/development/compilers/tinycc/default.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
-    "--cc=${stdenv.cc.targetPrefix}cc"
-    "--ar=${stdenv.cc.targetPrefix}ar"
+    "--cc=$CC"
+    "--ar=$AR"
     "--crtprefix=${lib.getLib stdenv.cc.libc}/lib"
     "--sysincludepaths=${lib.getDev stdenv.cc.libc}/include:{B}/include"
     "--libpaths=${lib.getLib stdenv.cc.libc}/lib"
