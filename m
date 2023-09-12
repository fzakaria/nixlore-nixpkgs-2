From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] Add truss, fix libpam
Date: Tue, 12 Sep 2023 18:29:59 +0000
Message-ID: <254801.patch.6ee0e27856e8@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/6ee0e27856e80978a78a66b885540310f00b811a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix      |  2 ++
 pkgs/os-specific/bsd/freebsd/libpam.nix       |  2 +-
 pkgs/os-specific/bsd/freebsd/libsysdecode.nix | 13 +++++++++++++
 pkgs/os-specific/bsd/freebsd/truss.nix        |  9 +++++++++
 4 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/libsysdecode.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/truss.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 122c27899f3a..2782a5c802cd 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -118,6 +118,8 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libbsm = callPackage ./libbsm.nix {};
   cap_mkdb = callPackage ./cap_mkdb.nix {};
   pwd_mkdb = callPackage ./pwd_mkdb.nix {};
+  truss = callPackage ./truss.nix {};
+  libsysdecode = callPackage ./libsysdecode.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/libpam.nix b/pkgs/os-specific/bsd/freebsd/libpam.nix
index 4eef44b825f0..8459b0c035bc 100644
--- a/pkgs/os-specific/bsd/freebsd/libpam.nix
+++ b/pkgs/os-specific/bsd/freebsd/libpam.nix
@@ -17,7 +17,7 @@ mkDerivation {
   preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T_DECLARED -D_SIZE_T -Dsize_t=__SIZE_TYPE__ -D_WCHAR_T"
   '' + ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$BSDSRCDIR/lib/libpam/libpam"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$BSDSRCDIR/lib/libpam/libpam -DOPENPAM_MODULES_DIRECTORY=\"$out/lib\""
   '';
 
   MK_TESTS = "no";
diff --git a/pkgs/os-specific/bsd/freebsd/libsysdecode.nix b/pkgs/os-specific/bsd/freebsd/libsysdecode.nix
new file mode 100644
index 000000000000..8277cd1cf326
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libsysdecode.nix
@@ -0,0 +1,13 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "lib/libsysdecode";
+  extraPaths = ["sys" "libexec/rtld-elf"];
+
+  preBuild = (lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '') + ''
+    sed -E -i -e "s|..INCLUDEDIR.|${stdenv.cc.libc}/include|g" $BSDSRCDIR/lib/libsysdecode/Makefile
+  '';
+
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/truss.nix b/pkgs/os-specific/bsd/freebsd/truss.nix
new file mode 100644
index 000000000000..77dcd8adda9d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/truss.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, lib, stdenv, libsysdecode, ... }:
+mkDerivation {
+  path = "usr.bin/truss";
+  buildInputs = [libsysdecode];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
