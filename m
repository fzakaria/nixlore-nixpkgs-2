From: "David Knaack" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmsbd-tools: move rundir and sysconfdir out of store
Date: Wed, 20 Sep 2023 13:26:35 +0000
Message-ID: <256303.patch.3cbb16e24866@nixpkgs.nixlore.dev>
In-Reply-To: <256303@nixpkgs.nixlore.dev>
References: <256303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256303/commits/3cbb16e24866148c7f7a01090e257e55d76963b8
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ksmbd-tools/default.nix      |  4 +++-
 .../ksmbd-tools/fix-sample-config-install-dir.patch | 13 +++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/ksmbd-tools/fix-sample-config-install-dir.patch

diff --git a/pkgs/os-specific/linux/ksmbd-tools/default.nix b/pkgs/os-specific/linux/ksmbd-tools/default.nix
index 6813e773a959..86775d35e6d7 100644
--- a/pkgs/os-specific/linux/ksmbd-tools/default.nix
+++ b/pkgs/os-specific/linux/ksmbd-tools/default.nix
@@ -22,13 +22,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-GZccOlp9zZMqtv3+u8JnKFfIe8sjwbZBLkDk8lt3CGk=";
   };
 
+  patches = [ ./fix-sample-config-install-dir.patch ];
+
   buildInputs = [ glib libnl ] ++ lib.optional withKerberos libkrb5;
 
   nativeBuildInputs = [ autoconf automake libtool pkg-config ];
 
   preConfigure = "./autogen.sh";
 
-  configureFlags = lib.optional withKerberos "--enable-krb5";
+  configureFlags = ["--with-rundir=/run" "--sysconfdir=/etc"] ++ lib.optionals withKerberos ["--enable-krb5"];
 
   meta = with lib; {
     description = "Userspace utilities for the ksmbd kernel SMB server";
diff --git a/pkgs/os-specific/linux/ksmbd-tools/fix-sample-config-install-dir.patch b/pkgs/os-specific/linux/ksmbd-tools/fix-sample-config-install-dir.patch
new file mode 100644
index 000000000000..04a3b6daba62
--- /dev/null
+++ b/pkgs/os-specific/linux/ksmbd-tools/fix-sample-config-install-dir.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.am b/Makefile.am
+index 0014d7e..620477f 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -11,7 +11,7 @@ EXTRA_DIST = include \
+ 	     meson.build \
+ 	     meson_options.txt
+
+-pkgsysconfdir = $(sysconfdir)/ksmbd
++pkgsysconfdir = $(out)$(sysconfdir)/ksmbd
+ dist_pkgsysconf_DATA = ksmbd.conf.example
+
+ man_MANS = ksmbd.conf.5 ksmbdpwd.db.5
\ No newline at end of file
