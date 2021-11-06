From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rr-zen_workaround: mark x86_64-only
Date: Sat, 06 Nov 2021 10:30:19 +0000
Message-ID: <144853.patch.41c1992830bb@nixpkgs.nixlore.dev>
In-Reply-To: <144853@nixpkgs.nixlore.dev>
References: <144853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144853/commits/41c1992830bb7d78da21065d7db0329ed7feb03a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will stop Hydra trying to build it for aarch64.
---
 pkgs/development/tools/analysis/rr/zen_workaround.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/rr/zen_workaround.nix b/pkgs/development/tools/analysis/rr/zen_workaround.nix
index a79c70821558..193e70d0d95d 100644
--- a/pkgs/development/tools/analysis/rr/zen_workaround.nix
+++ b/pkgs/development/tools/analysis/rr/zen_workaround.nix
@@ -2,7 +2,7 @@
 
 /* The python script shouldn't be needed for users of this kernel module.
   https://github.com/rr-debugger/rr/blob/master/scripts/zen_workaround.py
-  The module itself is called "zen_workaround" (a bit generic unfortunatelly).
+  The module itself is called "zen_workaround" (a bit generic unfortunately).
 */
 stdenv.mkDerivation rec {
   pname = "rr-zen_workaround";
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/rr-debugger/rr/wiki/Zen#kernel-module";
     license = licenses.gpl2;
     maintainers = [ maintainers.vcunat ];
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
     broken = versionOlder kernel.version "4.19"; # 4.14 breaks and 4.19 works
   };
 }
