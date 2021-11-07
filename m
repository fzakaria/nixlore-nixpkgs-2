From: "Dmitry Bogatov" <kaction@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/misc/indent/default.nix
Date: Sun, 07 Nov 2021 01:34:36 +0000
Message-ID: <144957.patch.20121dc08dc3@nixpkgs.nixlore.dev>
In-Reply-To: <144957@nixpkgs.nixlore.dev>
References: <144957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144957/commits/20121dc08dc32bf2f2caa0097f038e299bfb16b3
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>
---
 pkgs/development/tools/misc/indent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/indent/default.nix b/pkgs/development/tools/misc/indent/default.nix
index c7588e2d028d..b6b9cdd305c5 100644
--- a/pkgs/development/tools/misc/indent/default.nix
+++ b/pkgs/development/tools/misc/indent/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
 
   nativeBuildInputs = [ texinfo ];
-  pkgsBuildBuild = [ buildPackages.stdenv.cc ];
+  pkgsBuildBuild = [ buildPackages.stdenv.cc ]; # needed when cross-compiling
 
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang
     "-Wno-implicit-function-declaration";
