From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rsync: Fix `enable*` options breaking build if disabled.
Date: Mon, 27 Dec 2021 16:18:05 +0000
Message-ID: <152354.patch.11997b6739e9@nixpkgs.nixlore.dev>
In-Reply-To: <152354@nixpkgs.nixlore.dev>
References: <152354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152354/commits/11997b6739e990b14d7c2402c562d5259448190e
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rsync's configure script now complains if these on-by-default dependencies
cannot be found; example:

    Configure found the following issues:

    - Failed to find openssl/md4.h and openssl/md5.h for openssl crypto lib support.
    - Failed to find xxhash.h for xxhash checksum support.

    See the INSTALL file for hints on how to install the missing libraries and/or
    how to generate (or fetch) man pages:
        https://github.com/WayneD/rsync/blob/master/INSTALL.md

    To disable one or more features, the relevant configure options are:
        --disable-openssl
        --disable-xxhash

This commit passes the flags as required.

Example to test (with `pkgsStatic`):

    NIX_PATH=nixpkgs=. nix-build --no-out-link --expr 'with import <nixpkgs> {}; pkgsStatic.rsync.override (old: { enableOpenSSL = false; enableXXHash = false; })'
---
 pkgs/applications/networking/sync/rsync/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index dc3e8b25e70a..1c133dac9cc9 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -50,6 +50,12 @@ stdenv.mkDerivation rec {
     # links them even.
     "--with-included-zlib=no"
   ]
+  ++ lib.optional (!enableACLs) "--disable-acl-support"
+  ++ lib.optional (!enableOpenSSL) "--disable-openssl"
+  ++ lib.optional (!enableXXHash) "--disable-xxhash"
+  ++ lib.optional (!enableZstd) "--disable-zstd"
+  ++ lib.optional (!enableLZ4) "--disable-lz4"
+
   # Work around issue with cross-compilation:
   #     configure.sh: error: cannot run test program while cross compiling
   # Remove once 3.2.4 or more recent is released.
