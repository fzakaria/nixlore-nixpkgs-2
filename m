From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] postgresql: Remove dev dependencies from closure
Date: Sun, 03 Jul 2022 00:46:23 +0000
Message-ID: <179962.patch.3f66a1749f07@nixpkgs.nixlore.dev>
In-Reply-To: <179962@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962/commits/3f66a1749f074824ec3ab853944c9c57684b4e42
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pg_config` stores configure flags into the library/program for debugging
or something. Since `PKG_CONFIG_PATH` somehow ends up in there, `dev` outputs
of dependencies get pulled into the runtime closure.

Let’s clear the paths in the variable to reduce the closure size.

Reduces size of out: 287.8M → 236.5M
---
 pkgs/servers/sql/postgresql/default.nix       | 27 +++++++++++++++++++
 ...ve-refs-from-configure-flags-upto-12.patch | 13 +++++++++
 .../remove-refs-from-configure-flags.patch    | 13 +++++++++
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags-upto-12.patch
 create mode 100644 pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags.patch

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index ec2f95f5bd55..44581e85c861 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -3,6 +3,13 @@ let
   generic =
       # dependencies
       { stdenv, lib, fetchurl, makeWrapper, fetchpatch
+      , autoreconfHook269
+      , perl
+      , docbook_xml_dtd_45
+      , docbook_xml_dtd_42
+      , libxslt
+      , docbook-xsl-nons
+      , runCommand
       , glibc, zlib, readline, openssl, icu, lz4, zstd, systemd, libossp_uuid
       , pkg-config, libxml2, tzdata, libkrb5, substituteAll, darwin
 
@@ -68,6 +75,12 @@ let
     nativeBuildInputs = [
       makeWrapper
       pkg-config
+      # We are patching configure.ac
+      autoreconfHook269
+      perl
+      (if atLeast "13" then docbook_xml_dtd_45 else docbook_xml_dtd_42)
+      libxslt
+      docbook-xsl-nons
     ]
       ++ lib.optionals jitSupport [ llvmPackages.llvm.dev nukeReferences patchelf ];
 
@@ -111,6 +124,20 @@ let
         locale = "${if stdenv.isDarwin then darwin.adv_cmds else lib.getBin stdenv.cc.libc}/bin/locale";
       })
 
+      # Remove references to output paths from configure flags
+      # recorded in the software.
+      (if atLeast "14" then ./patches/remove-refs-from-configure-flags.patch
+      else if atLeast "13" then
+        runCommand
+          "remove-refs-from-configure-flags.patch"
+          {
+            patch = ./patches/remove-refs-from-configure-flags.patch;
+          }
+          ''
+            substitute "$patch" "$out" --replace "configure.ac" "configure.in"
+          ''
+      else ./patches/remove-refs-from-configure-flags-upto-12.patch)
+
     ] ++ lib.optionals stdenv'.hostPlatform.isMusl (
       let
         self = {
diff --git a/pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags-upto-12.patch b/pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags-upto-12.patch
new file mode 100644
index 000000000000..0dbaa29f426b
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags-upto-12.patch
@@ -0,0 +1,13 @@
+--- a/src/Makefile.global.in
++++ b/src/Makefile.global.in
+@@ -75,7 +75,7 @@ endif # not PGXS
+ vpathsearch = `for f in $(addsuffix /$(1),$(subst :, ,. $(VPATH))); do test -r $$f && echo $$f && break; done`
+ 
+ # Saved arguments from configure
+-configure_args = @configure_args@
++configure_args = $(shell echo '@configure_args@' | sed -E 's~/nix/store/.{32}-~/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-~g')
+ 
+ 
+ ##########################################################################
+diff --git a/src/common/Makefile b/src/common/Makefile
+index 873fbb6..b6476b4 100644
diff --git a/pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags.patch b/pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags.patch
new file mode 100644
index 000000000000..e16466be73ce
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 6c6f997..6e39e94 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -27,7 +27,7 @@ AC_COPYRIGHT([Copyright (c) 1996-2022, PostgreSQL Global Development Group])
+ AC_CONFIG_SRCDIR([src/backend/access/common/heaptuple.c])
+ AC_CONFIG_AUX_DIR(config)
+ AC_PREFIX_DEFAULT(/usr/local/pgsql)
+-AC_DEFINE_UNQUOTED(CONFIGURE_ARGS, ["$ac_configure_args"], [Saved arguments from configure])
++AC_DEFINE_UNQUOTED(CONFIGURE_ARGS, ["`echo "$ac_configure_args" | sed -E 's~/nix/store/.{32}-~/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-~g'`"], [Saved arguments from configure])
+ 
+ [PG_MAJORVERSION=`expr "$PACKAGE_VERSION" : '\([0-9][0-9]*\)'`]
+ [PG_MINORVERSION=`expr "$PACKAGE_VERSION" : '.*\.\([0-9][0-9]*\)'`]
