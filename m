From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] freebsd.locale: init
Date: Tue, 12 Sep 2023 18:30:02 +0000
Message-ID: <254801.patch.aecca2ea3330@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/aecca2ea3330f15c423a87e331c2fd38734bdb5c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix |  1 +
 pkgs/os-specific/bsd/freebsd/locale.nix  | 10 ++++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/locale.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 9f1c5a68ea0f..ff6ee0ba19c3 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -90,6 +90,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libprocstat = callPackage ./libprocstat.nix {};
   libexecinfo = callPackage ./libexecinfo.nix {};
   localedef = callPackage ./localedef.nix {};
+  locale = callPackage ./locale.nix {};
   config = callPackage ./config.nix {};
   libsbuf = callPackage ./libsbuf.nix {};
   file2c = callPackage ./file2c.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/locale.nix b/pkgs/os-specific/bsd/freebsd/locale.nix
new file mode 100644
index 000000000000..ecc5a137aff3
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/locale.nix
@@ -0,0 +1,10 @@
+{ mkDerivation, libsbuf, ... }:
+mkDerivation {
+  path = "usr.bin/locale";
+
+  buildInputs = [ libsbuf ];
+
+  extraPaths = [ "lib/libc/locale" ];
+
+  MK_TESTS = "no";
+}
