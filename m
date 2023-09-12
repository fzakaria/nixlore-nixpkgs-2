From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] freebsd.syslogd: init
Date: Tue, 12 Sep 2023 18:30:12 +0000
Message-ID: <254801.patch.3dbac1d29dca@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/3dbac1d29dca1ea8dad41912993032fc883a3abc
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix |  1 +
 pkgs/os-specific/bsd/freebsd/syslogd.nix | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/syslogd.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 38347a317779..406c139193c0 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -126,6 +126,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libsysdecode = callPackage ./libsysdecode.nix {};
   shutdown = callPackage ./shutdown.nix {};
   reboot = callPackage ./reboot.nix {};
+  syslogd = callPackage ./syslogd.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/syslogd.nix b/pkgs/os-specific/bsd/freebsd/syslogd.nix
new file mode 100644
index 000000000000..cb64ca0ac429
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/syslogd.nix
@@ -0,0 +1,23 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "usr.sbin/syslogd";
+
+  extraPaths = [ "usr.bin/wall" "sys/sys" ];
+
+  # These want to install some config files which we don't want
+  MK_FTP = "no";
+  MK_LPR = "no";
+  MK_PPP = "no";
+
+  MK_TESTS = "no";
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  meta = with lib; {
+    description = "FreeBSD syslog daemon";
+    maintainers = with maintainers; [ artemist ];
+    platforms = platforms.freebsd;
+    license = licenses.bsd2;
+  };
+}
