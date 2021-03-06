From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android: replace '$(pwd)' by '.'
Date: Sat, 06 Mar 2021 05:50:26 +0000
Message-ID: <115229.patch.c03f846b4670@nixpkgs.nixlore.dev>
In-Reply-To: <115229@nixpkgs.nixlore.dev>
References: <115229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115229/commits/c03f846b46705d282b047a15175203afa3776ed0
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/ndk-bundle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index 5b7d5a3f1bab..26d6a847b4d0 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -15,13 +15,13 @@ deployAndroidPackage {
     patchShebangs .
 
     # Fix the shebangs of the auto-generated scripts.
-    substituteInPlace $(pwd)/build/tools/make_standalone_toolchain.py \
+    substituteInPlace ./build/tools/make_standalone_toolchain.py \
       --replace '#!/bin/bash' '#!${pkgs.bash}/bin/bash'
 
   '' + lib.optionalString (builtins.compareVersions (lib.getVersion package) "21" > 0) ''
     patch -p1 \
       --no-backup-if-mismatch < ${./make_standalone_toolchain.py_18.patch} || true
-    wrapProgram $(pwd)/build/tools/make_standalone_toolchain.py --prefix PATH : "${runtime_paths}"
+    wrapProgram ./build/tools/make_standalone_toolchain.py --prefix PATH : "${runtime_paths}"
   '' + ''
 
     # TODO: allow this stuff
