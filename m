From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] freebsd.libcrypt: init
Date: Tue, 12 Sep 2023 18:30:00 +0000
Message-ID: <254801.patch.954cb3e51313@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/954cb3e513139a1471af09d91857a34d41648ecd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix  |  1 +
 pkgs/os-specific/bsd/freebsd/libcrypt.nix | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/libcrypt.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 2782a5c802cd..61554db77f85 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -77,6 +77,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   iconv = callPackage ./iconv.nix {};
   libcapsicum = callPackage ./libcapsicum.nix {};
   libcasper = callPackage ./libcasper.nix {};
+  libcrypt = callPackage ./libcrypt.nix {};
   libnv = callPackage ./libnv.nix {};
   libutil = callPackage ./libutil.nix {};
   libjail = callPackage ./libjail.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/libcrypt.nix b/pkgs/os-specific/bsd/freebsd/libcrypt.nix
new file mode 100644
index 000000000000..005dae5f0494
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libcrypt.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, stdenv, lib, ... }:
+mkDerivation {
+  path = "lib/libcrypt";
+
+  extraPaths = [ "lib/libmd" "sys/crypto/sha2" ];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+  MK_TESTS = "no";
+}
