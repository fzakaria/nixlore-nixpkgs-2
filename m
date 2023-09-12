From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] freebsd.limits: init
Date: Tue, 12 Sep 2023 18:30:21 +0000
Message-ID: <254801.patch.e9b8f5b7cd64@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/e9b8f5b7cd646d8a118c02ee42f59320082858ad
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix |  1 +
 pkgs/os-specific/bsd/freebsd/limits.nix  | 10 ++++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/limits.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 9338a879ae0c..bfad04a38309 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -106,6 +106,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libutil = callPackage ./libutil.nix {};
   libxo = callPackage ./libxo.nix {};
   libypclnt = callPackage ./libypclnt.nix {};
+  limits = callPackage ./limits.nix {};
   locale = callPackage ./locale.nix {};
   localedef = callPackage ./localedef.nix {};
   locales = callPackage ./locales.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/limits.nix b/pkgs/os-specific/bsd/freebsd/limits.nix
new file mode 100644
index 000000000000..02d9d03f3d50
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/limits.nix
@@ -0,0 +1,10 @@
+{ lib, stdenv, mkDerivation, libutil, ... }:
+mkDerivation {
+  path = "usr.bin/limits";
+  buildInputs = [ libutil ];
+
+  MK_TESTS = "no";
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
