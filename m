From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules-closure: unconditionally create version dir
Date: Thu, 25 Feb 2021 09:54:54 +0000
Message-ID: <114336.patch.cb8441eea6a0@nixpkgs.nixlore.dev>
In-Reply-To: <114336@nixpkgs.nixlore.dev>
References: <114336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114336/commits/cb8441eea6a08cc1178c5856521e64dbb51c9ff9
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires us to pass the kernel version (that is the
one of the modules directory) to the builder.
---
 pkgs/build-support/kernel/modules-closure.nix |  7 ++++---
 pkgs/build-support/kernel/modules-closure.sh  | 10 +++++-----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.nix b/pkgs/build-support/kernel/modules-closure.nix
index d82e279799ba..3cb1860032cf 100644
--- a/pkgs/build-support/kernel/modules-closure.nix
+++ b/pkgs/build-support/kernel/modules-closure.nix
@@ -5,11 +5,12 @@
 
 { stdenvNoCC, kernel, firmware, nukeReferences, rootModules
 , kmod, allowMissing ? false }:
-
-stdenvNoCC.mkDerivation {
+let
+  version = kernel.passthru.modDirVersion;
+in stdenvNoCC.mkDerivation {
   name = kernel.name + "-shrunk";
   builder = ./modules-closure.sh;
   nativeBuildInputs = [ nukeReferences kmod ];
-  inherit kernel firmware rootModules allowMissing;
+  inherit kernel firmware rootModules allowMissing version;
   allowedReferences = ["out"];
 }
diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 3b3a38ea1d33..8873984e677c 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -1,11 +1,15 @@
 source $stdenv/setup
 
+echo "kernel version is $version"
+
+# Always create the modules/$version dir, so the kernel version can be obtained from the output store path.
+mkdir -p $out/lib/modules/"$version"
+
 # When no modules are built, the $out/lib/modules directory will not
 # exist. Because the rest of the script assumes it does exist, we
 # handle this special case first.
 if ! test -d "$kernel/lib/modules"; then
     if test -z "$rootModules" || test -n "$allowMissing"; then
-        mkdir -p "$out"
         exit 0
     else
         echo "Required modules: $rootModules"
@@ -14,12 +18,8 @@ if ! test -d "$kernel/lib/modules"; then
     fi
 fi
 
-version=$(cd $kernel/lib/modules && ls -d *)
-
-echo "kernel version is $version"
 
 # Determine the dependencies of each root module.
-mkdir -p $out/lib/modules/"$version"
 touch closure
 for module in $rootModules; do
     echo "root module: $module"
