From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] buildLinux: uncompressed kernel for debug should go into debug output
Date: Fri, 21 Jul 2023 19:32:02 +0000
Message-ID: <244706.patch.e5d500a9cc36@nixpkgs.nixlore.dev>
In-Reply-To: <244706@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706/commits/e5d500a9cc363d498bc74212655c1995cb69267d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, we were sending the uncompressed kernel into the dev output.

I'm not sure there is a good reason for that, I am moving it in the debug output.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 12d9c67914ba..0447bbda6bff 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -337,7 +337,8 @@ stdenv.mkDerivation ({
         cp -HR $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/$f
       fi
     done
-    ln -s $dev/lib/modules/${modDirVersion}/build/vmlinux $dev
+    mkdir $debug/
+    ln -s $dev/lib/modules/${modDirVersion}/build/vmlinux $debug
 
     # !!! No documentation on how much of the source tree must be kept
     # If/when kernel builds fail due to missing files, you can add
@@ -429,5 +430,5 @@ stdenv.mkDerivation ({
 } // optionalAttrs (pos != null) {
   inherit pos;
 } // optionalAttrs isModular {
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "debug" ];
 }))
