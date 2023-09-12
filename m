From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] freebsd.newsyslog: init
Date: Tue, 12 Sep 2023 18:30:18 +0000
Message-ID: <254801.patch.7668bdcf378f@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/7668bdcf378f3daf4df482d2d86afe23ea6896b1
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix   |  1 +
 pkgs/os-specific/bsd/freebsd/newsyslog.nix | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/newsyslog.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index b51cda900225..9338a879ae0c 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -116,6 +116,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   mknod = callPackage ./mknod.nix {};
   mount = callPackage ./mount.nix {};
   mtree = callPackage ./mtree.nix {};
+  newsyslog = callPackage ./newsyslog.nix {};
   nscd = callPackage ./nscd.nix {};
   protect = callPackage ./protect.nix {};
   pwd_mkdb = callPackage ./pwd_mkdb.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/newsyslog.nix b/pkgs/os-specific/bsd/freebsd/newsyslog.nix
new file mode 100644
index 000000000000..f53b6da144ac
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/newsyslog.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, compatIfNeeded, libsbuf, ... }:
+mkDerivation {
+  path = "usr.sbin/newsyslog";
+
+  buildInputs = compatIfNeeded ++ [ libsbuf ];
+
+  # The only subdir is newsyslog.conf.d, all config files we don't want
+  postPatch = ''
+    sed -E -i -e '/^SUBDIR/d' $BSDSRCDIR/usr.sbin/newsyslog/Makefile
+  '';
+}
