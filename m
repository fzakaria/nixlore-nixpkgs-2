From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] freebsd.{reboot,shutdown}: init
Date: Tue, 12 Sep 2023 18:30:10 +0000
Message-ID: <254801.patch.ce4aa6c00da1@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/ce4aa6c00da1f2978403ffd80f6cdebe004c197a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix  |  2 ++
 pkgs/os-specific/bsd/freebsd/reboot.nix   |  9 +++++++++
 pkgs/os-specific/bsd/freebsd/shutdown.nix | 11 +++++++++++
 3 files changed, 22 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/reboot.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/shutdown.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index a2b007fb2e6a..38347a317779 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -124,6 +124,8 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   pwd_mkdb = callPackage ./pwd_mkdb.nix {};
   truss = callPackage ./truss.nix {};
   libsysdecode = callPackage ./libsysdecode.nix {};
+  shutdown = callPackage ./shutdown.nix {};
+  reboot = callPackage ./reboot.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/reboot.nix b/pkgs/os-specific/bsd/freebsd/reboot.nix
new file mode 100644
index 000000000000..86c227b37ddc
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/reboot.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "sbin/reboot";
+
+  MK_TESTS = "no";
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/shutdown.nix b/pkgs/os-specific/bsd/freebsd/shutdown.nix
new file mode 100644
index 000000000000..28928e0c4c81
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/shutdown.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "sbin/shutdown";
+
+  MK_TESTS = "no";
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '' + ''
+    sed -i 's/4554/0554/' Makefile
+  '';
+}
