From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] frebsd.services_mkdb: init
Date: Tue, 12 Sep 2023 18:30:17 +0000
Message-ID: <254801.patch.b1853139290a@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/b1853139290aef84e681ab7cbefbc7f292604ea1
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix       | 1 +
 pkgs/os-specific/bsd/freebsd/services_mkdb.nix | 8 ++++++++
 2 files changed, 9 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/services_mkdb.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index f1159f0d2053..b51cda900225 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -123,6 +123,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   rcorder = callPackage ./rcorder.nix {};
   reboot = callPackage ./reboot.nix {};
   rpcgen = callPackage ./rpcgen.nix {};
+  services_mkdb = callPackage ./services_mkdb.nix {};
   shutdown = callPackage ./shutdown.nix {};
   stat = callPackage ./stat.nix {};
   sysctl = callPackage ./sysctl.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/services_mkdb.nix b/pkgs/os-specific/bsd/freebsd/services_mkdb.nix
new file mode 100644
index 000000000000..56b6ea860de3
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/services_mkdb.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, ... }:
+mkDerivation {
+  path = "usr.sbin/services_mkdb";
+  postInstall = ''
+    mkdir -p $out/etc
+    cp $BSDSRCDIR/usr.sbin/services_mkdb/services $out/etc/services
+  '';
+}
