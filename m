From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aerospike: drop blanket -Werror
Date: Sat, 02 Oct 2021 18:22:53 +0000
Message-ID: <140306.patch.0b1836143d5c@nixpkgs.nixlore.dev>
In-Reply-To: <140306@nixpkgs.nixlore.dev>
References: <140306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140306/commits/0b1836143d5c8f1c767361144400a3c2d28f345f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time -Werror causes build error on gcc-11:

    $ nix build --impure --expr 'with import ./. {}; aerospike.override { stdenv = gcc11Stdenv; }'
    ...
    fabric/clustering.c: In function 'msg_succession_list_field_set.constprop':
    fabric/clustering.c:3750:9: error: '<unknown>' may be used uninitialized [-Werror=maybe-uninitialized]
     3750 |         msg_set_buf(msg, field, (uint8_t*)succession_buffer, buffer_size,
          |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     3751 |                         MSG_SET_COPY);
          |                         ~~~~~~~~~~~~~

Let's drop -Werror and stop adding downstream -Wno-error= workarounds.
---
 pkgs/servers/nosql/aerospike/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/nosql/aerospike/default.nix b/pkgs/servers/nosql/aerospike/default.nix
index db7b39ac5c7a..eafb96d4551e 100644
--- a/pkgs/servers/nosql/aerospike/default.nix
+++ b/pkgs/servers/nosql/aerospike/default.nix
@@ -15,16 +15,12 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf automake libtool ];
   buildInputs = [ openssl zlib ];
 
-  NIX_CFLAGS_COMPILE = [
-    "-Wno-error=format-truncation"
-    "-Wno-error=address-of-packed-member"
-    "-Wno-error=format-overflow"
-    "-Wno-error=stringop-truncation"
-  ];
-
   preBuild = ''
     patchShebangs build/gen_version
     substituteInPlace build/gen_version --replace 'git describe' 'echo ${version}'
+
+    # drop blanket -Werror
+    substituteInPlace make_in/Makefile.in --replace '-Werror' ' '
   '';
 
   installPhase = ''
