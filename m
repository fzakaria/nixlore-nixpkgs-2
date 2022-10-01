From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssl: fix Configure script for mips64*-linux-*abin32
Date: Sat, 01 Oct 2022 04:19:21 +0000
Message-ID: <193843.patch.44fb9f07c8d8@nixpkgs.nixlore.dev>
In-Reply-To: <193843@nixpkgs.nixlore.dev>
References: <193843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193843/commits/44fb9f07c8d89e25021185af760592775888e631
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submitted upstream:

  https://github.com/openssl/openssl/pull/19320

This commit includes `SIXTY_FOUR_BIT` in the `Configure` script's `bn_ops`.  All
the other mips64n32 platforms have this flag, but for some reason it is missing
on linux.  Without it, there is heap corruption.  With it, all is well.
---
 ...ps64n32-add-SIXTY_FOUR_BIT-to-bn_ops.patch | 55 +++++++++++++++++++
 .../development/libraries/openssl/default.nix |  3 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/libraries/openssl/1.1/mips64n32-add-SIXTY_FOUR_BIT-to-bn_ops.patch

diff --git a/pkgs/development/libraries/openssl/1.1/mips64n32-add-SIXTY_FOUR_BIT-to-bn_ops.patch b/pkgs/development/libraries/openssl/1.1/mips64n32-add-SIXTY_FOUR_BIT-to-bn_ops.patch
new file mode 100644
index 000000000000..a2df21a4743d
--- /dev/null
+++ b/pkgs/development/libraries/openssl/1.1/mips64n32-add-SIXTY_FOUR_BIT-to-bn_ops.patch
@@ -0,0 +1,55 @@
+From 935f70ce1a5f9e5f8f4d8cccee0f7d8e92d79f94 Mon Sep 17 00:00:00 2001
+From: Adam Joseph <adam@westernsemico.com>
+Date: Fri, 30 Sep 2022 20:55:29 -0700
+Subject: [PATCH] Configurations: mips64*-linux-*abin32 needs bn_ops
+ SIXTY_FOUR_BIT
+
+The IRIX mips64-cpu, n32-abi configurations include SIXTY_FOUR_BIT in bn_ops,
+but it is missing from mips64*-linux-*abin32 (which OpenSSL calls
+"linux-mips64").  This causes heap corruption when verifying TLS certificates
+(which tend to be RSA-signed) with openssl 1.1.1q:
+
+```
+nix@oak:~$ /nix/store/4k04dh6a1zs6hxiacwcg4a4nvxvgli2j-openssl-mips64el-unknown-linux-gnuabin32-1.1.1q-bin/bin/openssl s_client -host www.google.com -port 443free(): invalid pointer
+Aborted
+```
+
+and a slightly different failure with current HEAD:
+
+```
+nix@oak:~$ /nix/store/9bqxharxajsl9fid0c8ls6fb9wxp8kdc-openssl-mips64el-unknown-linux-gnuabin32-1.1.1q-bin/bin/openssl s_client -host www.google.com -port 443
+Connecting to 142.250.180.4
+CONNECTED(00000003)
+Fatal glibc error: malloc assertion failure in sysmalloc: (old_top == initial_top (av) && old_size == 0) || ((unsigned long) (old_size) >= MINSIZE && prev_inuse (old_top) && ((unsigned long) old_end & (pagesize - 1)) == 0)
+Aborted
+```
+
+Applying this patch and recompiling produces the expected output instead of a
+crash.
+
+Note that Gentoo (and to my knowledge all other other distributions which
+support mips64n32) use the `linux-generic32` configuration, which uses only
+32-bit arithmetic (rather than full 64-bit arithmetic) and lacks assembler
+implementations for the SHA hash functions:
+
+  https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-libs/openssl/files/gentoo.config-1.0.2#n102
+
+For support in nixpkgs we would like to use the full 64-bit integer registers
+and perlasm routines, so I'm submitting this upstream as well.
+
+Fixes #19319
+---
+ Configurations/10-main.conf | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Configurations/10-main.conf b/Configurations/10-main.conf
+index 50756cb4255..483bb50c408 100644
+--- a/Configurations/10-main.conf
++++ b/Configurations/10-main.conf
+@@ -797,5 +797,5 @@ my %targets = (
+         cflags           => add("-mabi=n32"),
+         cxxflags         => add("-mabi=n32"),
+-        bn_ops           => "RC4_CHAR",
++        bn_ops           => "RC4_CHAR SIXTY_FOUR_BIT",
+         asm_arch         => 'mips64',
+         perlasm_scheme   => "n32",
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 78cc680c7be5..8af9361bf016 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -223,6 +223,9 @@ in {
        else ./use-etc-ssl-certs.patch)
     ] ++ lib.optionals (stdenv.isDarwin && (builtins.substring 5 5 version) < "m") [
       ./1.1/macos-yosemite-compat.patch
+    ] ++ lib.optionals (stdenv.hostPlatform.isMips64n32) [
+      # submitted upstream: https://github.com/openssl/openssl/pull/19320
+      ./1.1/mips64n32-add-SIXTY_FOUR_BIT-to-bn_ops.patch
     ];
     withDocs = true;
   };
