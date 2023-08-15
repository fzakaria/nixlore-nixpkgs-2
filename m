From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] gccWithoutTargetLibc: allow to specify the version of gcc
Date: Tue, 15 Aug 2023 08:58:01 +0000
Message-ID: <249301.patch.5c317fcd0040@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/5c317fcd0040ee9652d2e2070ec179bd5cc07700
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit causes `gccWithoutTargetLibc` to use `callPackage` with
an argument `gcc_major_version` to indicate which version of gcc is
desired.  It defaults to `default-gcc-version`.
---
 pkgs/top-level/all-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed2b7de4f65b..243096f1275e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15700,9 +15700,10 @@ with pkgs;
 
   # The GCC used to build libc for the target platform. Normal gccs will be
   # built with, and use, that cross-compiled libc.
-  gccWithoutTargetLibc = assert stdenv.targetPlatform != stdenv.hostPlatform;
-    wrapCCWith {
-      cc = gccFun {
+  gccWithoutTargetLibc =
+    assert stdenv.targetPlatform != stdenv.hostPlatform;
+    callPackage ({ gcc_major_version }: wrapCCWith {
+      cc = (gccFun.override { inherit gcc_major_version; }) {
         # copy-pasted
         inherit noSysDirs;
 
@@ -15727,7 +15728,7 @@ with pkgs;
       bintools = binutilsNoLibc;
       libc = binutilsNoLibc.libc;
       extraPackages = [];
-  };
+  }) { gcc_major_version = toString default-gcc-version; };
 
   # This expression will be pushed into pkgs/development/compilers/gcc/common
   # once the top-level gcc/${version}/default.nix files are deduplicated.
