From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: reenable stackprotector on aarch64-darwin
Date: Sun, 04 Sep 2022 18:49:42 +0000
Message-ID: <189760.patch.e0a5a1c3a085@nixpkgs.nixlore.dev>
In-Reply-To: <189760@nixpkgs.nixlore.dev>
References: <189760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189760/commits/e0a5a1c3a0851aeb6e896bfe52b212c30f9ce3c7
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original error that required disabling the stack protector on
aarch64-darwin has been fixed in GCC.
---
 pkgs/development/r-modules/generic-builder.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index beb669d9893f..880fff44ed64 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation ({
   NIX_CFLAGS_COMPILE =
     lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
 
-  hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "stackprotector" ];
-
   configurePhase = ''
     runHook preConfigure
     export R_LIBS_SITE="$R_LIBS_SITE''${R_LIBS_SITE:+:}$out/library"
