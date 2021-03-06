From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] android: Fix shebangs in auto-generated android toolchain scripts
Date: Sat, 06 Mar 2021 05:50:25 +0000
Message-ID: <115229.patch.2985284ccbff@nixpkgs.nixlore.dev>
In-Reply-To: <115229@nixpkgs.nixlore.dev>
References: <115229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115229/commits/2985284ccbff8f9774079ce2d7f02cf328776705
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script make_standalone_toolchain.py autogenerates some shell scripts
when invoked. These scripts have a hardcoded shebang of '#!/bin/bash'.
The generated scripts obviously do not work in a Nix environment. This
commit makes sure the scripts have the correct shebang.
---
 pkgs/development/mobile/androidenv/ndk-bundle/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index f74b949a7b3c..5b7d5a3f1bab 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -14,6 +14,10 @@ deployAndroidPackage {
   patchInstructions = lib.optionalString (os == "linux") (''
     patchShebangs .
 
+    # Fix the shebangs of the auto-generated scripts.
+    substituteInPlace $(pwd)/build/tools/make_standalone_toolchain.py \
+      --replace '#!/bin/bash' '#!${pkgs.bash}/bin/bash'
+
   '' + lib.optionalString (builtins.compareVersions (lib.getVersion package) "21" > 0) ''
     patch -p1 \
       --no-backup-if-mismatch < ${./make_standalone_toolchain.py_18.patch} || true
