From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] unixtools.getent: use freebsd version on freebsd
Date: Tue, 12 Sep 2023 18:29:42 +0000
Message-ID: <254801.patch.51e3fc99b8cd@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/51e3fc99b8cde79a16ad5c9608efb10f64cefcc0
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix | 1 +
 pkgs/os-specific/bsd/freebsd/getent.nix  | 7 +++++++
 pkgs/top-level/unixtools.nix             | 1 +
 3 files changed, 9 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/getent.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 54236aca1d15..f94cdb246f37 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -65,6 +65,7 @@ lib.makeScope newScope (self: with self; {
   tsort = callPackage ./tsort.nix {};
   lorder = callPackage ./lorder.nix {};
   rpcgen = callPackage ./rpcgen.nix {};
+  getent = callPackage ./getent.nix {};
   gencat = callPackage ./gencat.nix {};
   cp = callPackage ./cp.nix {};
   bin = callPackage ./bin.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/getent.nix b/pkgs/os-specific/bsd/freebsd/getent.nix
new file mode 100644
index 000000000000..b0bd18d8f219
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/getent.nix
@@ -0,0 +1,7 @@
+{ mkDerivation, stdenv, lib, ... }:
+mkDerivation {
+  path = "usr.bin/getent";
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list"
+  '';
+}
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 846e9d9f077e..a6759399733f 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -74,6 +74,7 @@ let
     getent = {
       linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc.getent
               else pkgs.netbsd.getent;
+      freebsd = pkgs.freebsd.getent;
       darwin = pkgs.netbsd.getent;
     };
     getopt = {
