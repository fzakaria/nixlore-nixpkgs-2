From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] Add sbin/init
Date: Tue, 12 Sep 2023 18:29:39 +0000
Message-ID: <254801.patch.8ae363fcfbb2@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/8ae363fcfbb221bb59f192a54c9d2808cd8f2504
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix |  1 +
 pkgs/os-specific/bsd/freebsd/init.nix    | 10 ++++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/init.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index c0da5db2e114..54236aca1d15 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -94,6 +94,7 @@ lib.makeScope newScope (self: with self; {
   mkimg = callPackage ./mkimg.nix {};
   makefs = callPackage ./makefs.nix {};
   librt = callPackage ./librt.nix {};
+  init = callPackage ./init.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/init.nix b/pkgs/os-specific/bsd/freebsd/init.nix
new file mode 100644
index 000000000000..1d9e0bf35f8d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/init.nix
@@ -0,0 +1,10 @@
+{ lib, stdenv, mkDerivation, ... }:
+mkDerivation {
+  path = "sbin/init";
+  extraPaths = ["sbin/mount"];
+  MK_TESTS = "no";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list"
+  '';
+}
