From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] makeInitrd: don't assume uImage => arm
Date: Sun, 20 Dec 2020 11:30:14 +0000
Message-ID: <107249.patch.85e0ae78276b@nixpkgs.nixlore.dev>
In-Reply-To: <107249@nixpkgs.nixlore.dev>
References: <107249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107249/commits/85e0ae78276bf7259d75888df89386f4a04214b3
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mips for example might use uImages too
---
 pkgs/build-support/kernel/make-initrd.nix | 3 ++-
 pkgs/build-support/kernel/make-initrd.sh  | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
index 3915335b8da8..f0a61d3476e8 100644
--- a/pkgs/build-support/kernel/make-initrd.nix
+++ b/pkgs/build-support/kernel/make-initrd.nix
@@ -18,6 +18,7 @@
 , prepend ? []
 , lib
 , makeUInitrd ? stdenvNoCC.hostPlatform.platform.kernelTarget == "uImage"
+, uInitrdArch ? stdenvNoCC.hostPlatform.parsed.cpu.family
 }:
 let
   # !!! Move this into a public lib function, it is probably useful for others
@@ -25,7 +26,7 @@ let
     lib.concatStringsSep "-" (filter (x: !(isList x)) (split "[^a-zA-Z0-9_=.?-]+" x));
 
 in stdenvNoCC.mkDerivation rec {
-  inherit name makeUInitrd;
+  inherit name makeUInitrd uInitrdArch;
 
   builder = ./make-initrd.sh;
 
diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index 0aeaedeb3724..822883a681f0 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -44,5 +44,5 @@ done
 
 if [ -n "$makeUInitrd" ]; then
     mv $out/initrd $out/initrd.gz
-    mkimage -A arm -O linux -T ramdisk -C gzip -d $out/initrd.gz $out/initrd
+    mkimage -A $uInitrdArch -O linux -T ramdisk -C gzip -d $out/initrd.gz $out/initrd
 fi
