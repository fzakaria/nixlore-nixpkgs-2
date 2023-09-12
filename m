From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] freebsd.localedef: init
Date: Tue, 12 Sep 2023 18:30:01 +0000
Message-ID: <254801.patch.28ad3641d85f@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/28ad3641d85f70a04f9b23231d94f95a6130fb3c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix   |  1 +
 pkgs/os-specific/bsd/freebsd/localedef.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/localedef.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 61554db77f85..9f1c5a68ea0f 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -89,6 +89,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libmemstat = callPackage ./libmemstat.nix {};
   libprocstat = callPackage ./libprocstat.nix {};
   libexecinfo = callPackage ./libexecinfo.nix {};
+  localedef = callPackage ./localedef.nix {};
   config = callPackage ./config.nix {};
   libsbuf = callPackage ./libsbuf.nix {};
   file2c = callPackage ./file2c.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/localedef.nix b/pkgs/os-specific/bsd/freebsd/localedef.nix
new file mode 100644
index 000000000000..56c4ec26f603
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/localedef.nix
@@ -0,0 +1,22 @@
+{ mkDerivation, buildPackages, buildFreebsd, lib, stdenv, ... }:
+mkDerivation {
+  path = "usr.bin/localedef";
+
+  extraPaths = [ "lib/libc/locale" "lib/libc/stdtime" "include" ];
+
+  nativeBuildInputs = (with buildPackages; [
+    bsdSetupHook
+    byacc
+  ]) ++ (with buildFreebsd; [
+    freebsdSetupHook
+    bmakeMinimal install
+  ]);
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '' + lib.optionalString (!stdenv.hostPlatform.isFreeBSD) ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I $src/usr.bin/localedef/bootstrap"
+  '';
+
+  MK_TESTS = "no";
+}
