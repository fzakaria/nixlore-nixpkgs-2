From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSUserEnvBubblewrap: generalize for non-x86_64
Date: Thu, 21 Jan 2021 10:26:37 +0000
Message-ID: <110303.patch.693498cdd467@nixpkgs.nixlore.dev>
In-Reply-To: <110303@nixpkgs.nixlore.dev>
References: <110303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110303/commits/693498cdd467a07945ca3c03dbd7a27497cb8fd7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhs-userenv-bubblewrap/env.nix             | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
index b9c719a4c78b..b45aa3f417ef 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
@@ -22,8 +22,8 @@
 # /lib will link to /lib32
 
 let
-  is64Bit = stdenv.hostPlatform.parsed.cpu.bits == 64;
-  isMultiBuild  = multiPkgs != null && is64Bit;
+  inherit (stdenv.hostPlatform) is64bit isx86_64;
+  isMultiBuild  = isx86_64 && multiPkgs != null;
   isTargetBuild = !isMultiBuild;
 
   # list of packages (usually programs) which are only be installed for the
@@ -32,7 +32,7 @@ let
 
   # list of packages which are installed for both x86 and x86_64 on x86_64
   # systems
-  multiPaths = multiPkgs pkgsi686Linux;
+  multiPaths = lib.optional isx86_64 (multiPkgs pkgsi686Linux);
 
   # base packages of the chroot
   # these match the host's architecture, glibc_multi is used for multilib
@@ -45,9 +45,7 @@ let
       gawk diffutils findutils gnused gnugrep
       gnutar gzip bzip2 xz
     ];
-  baseMultiPkgs = with pkgsi686Linux;
-    [ (toString gcc.cc.lib)
-    ];
+  baseMultiPkgs = lib.optional isx86_64 (toString pkgsi686Linux.gcc.cc.lib);
 
   ldconfig = writeShellScriptBin "ldconfig" ''
     exec ${pkgs.glibc.bin}/bin/ldconfig -f /etc/ld.so.conf -C /etc/ld.so.cache "$@"
@@ -106,7 +104,7 @@ let
   setupLibDirsTarget = ''
     # link content of targetPaths
     cp -rsHf ${staticUsrProfileTarget}/lib lib
-    ln -s lib lib${if is64Bit then "64" else "32"}
+    ln -s lib lib${if is64bit then "64" else "32"}
   '';
 
   # setup /lib, /lib32 and /lib64
