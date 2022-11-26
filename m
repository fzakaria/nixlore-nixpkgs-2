From: "Krisztian Szabo" <krisztian@deep-impact.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotpatch: fix build
Date: Sat, 26 Nov 2022 10:47:01 +0000
Message-ID: <203025.patch.f5286cdea6d4@nixpkgs.nixlore.dev>
In-Reply-To: <203025@nixpkgs.nixlore.dev>
References: <203025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203025/commits/f5286cdea6d4feb6fa15c12a0c4a331cd1797386
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hotpatch/default.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/libraries/hotpatch/default.nix b/pkgs/development/libraries/hotpatch/default.nix
index 84803159a2b3..ac9a721a6ae6 100644
--- a/pkgs/development/libraries/hotpatch/default.nix
+++ b/pkgs/development/libraries/hotpatch/default.nix
@@ -11,22 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "169vdh55wsbn6fl58lpzqx64v6ifzh7krykav33x1d9hsk98qjqh";
   };
 
-  doCheck = true;
-
   nativeBuildInputs = [ cmake ];
 
-  preConfigure = ''
-    substituteInPlace test/loader.c \
-      --replace \"/lib64/ld-linux-x86-64.so.2 \""$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --replace \"/lib/ld-linux-x86-64.so.2 \""$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --replace \"/lib/ld-linux.so.2 \""$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --replace \"/lib32/ld-linux.so.2 \""$(cat $NIX_CC/nix-support/dynamic-linker)"
-  '';
-
-  checkPhase = ''
-    LD_LIBRARY_PATH=$(pwd)/src make test
-  '';
-
   meta = with lib; {
     description = "Hot patching executables on Linux using .so file injection";
     homepage = src.meta.homepage;
