From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] freebsd.pwd_mkdb: init
Date: Tue, 12 Sep 2023 18:29:56 +0000
Message-ID: <254801.patch.77eb1c9282e5@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/77eb1c9282e5f5c5867b1972db54b072f326c388
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix  | 1 +
 pkgs/os-specific/bsd/freebsd/pwd_mkdb.nix | 6 ++++++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pwd_mkdb.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 22523bd3668a..122c27899f3a 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -117,6 +117,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libssh = callPackage ./libssh.nix {};
   libbsm = callPackage ./libbsm.nix {};
   cap_mkdb = callPackage ./cap_mkdb.nix {};
+  pwd_mkdb = callPackage ./pwd_mkdb.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/pwd_mkdb.nix b/pkgs/os-specific/bsd/freebsd/pwd_mkdb.nix
new file mode 100644
index 000000000000..27c3a9cec42a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pwd_mkdb.nix
@@ -0,0 +1,6 @@
+{ mkDerivation, ... }:
+mkDerivation {
+  path = "usr.sbin/pwd_mkdb";
+
+  extraPaths = [ "lib/libc/gen" ];
+}
