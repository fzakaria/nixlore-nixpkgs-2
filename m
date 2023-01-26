From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libelf: use the normal version on FreeBSD
Date: Thu, 26 Jan 2023 14:15:49 +0000
Message-ID: <212785.patch.ff4bd5db57cf@nixpkgs.nixlore.dev>
In-Reply-To: <212785@nixpkgs.nixlore.dev>
References: <212785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212785/commits/ff4bd5db57cf0587b5dccf5b199264f5de8586fe
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libelf-freebsd predates our current efforts at FreeBSD in Nixpkgs, and
I'm not sure how it could ever have been a libelf replacement, as it
just copies a bunch of C files into $out.  Let's just replace it with
the normal version (after we've fixed its build.)

We might end up wanting to use freebsd.libelf — I'm not sure, but
currently it doesn't even build so it's out of consideration for now.
---
 .../libraries/libelf-freebsd/default.nix      | 38 -------------------
 pkgs/development/libraries/libelf/default.nix | 13 ++++---
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 9 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/libraries/libelf-freebsd/default.nix

diff --git a/pkgs/development/libraries/libelf-freebsd/default.nix b/pkgs/development/libraries/libelf-freebsd/default.nix
deleted file mode 100644
index d4a8b8f6f219..000000000000
--- a/pkgs/development/libraries/libelf-freebsd/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, fetchsvn, stdenv, gnum4, tet }:
-
-stdenv.mkDerivation (rec {
-  version = "3258";
-  pname = "libelf-freebsd";
-
-  src = fetchsvn {
-    url = "svn://svn.code.sf.net/p/elftoolchain/code/trunk";
-    rev = (lib.strings.toInt version);
-    name = "elftoolchain-${version}";
-    sha256 = "1rcmddjanlsik0b055x8k914r9rxs8yjsvslia2nh1bhzf1lxmqz";
-  };
-
-  buildInputs = [ gnum4 tet ];
-
-  buildPhase = ''
-    PATH=/sbin:/bin:/usr/sbin:/usr/bin:/usr/local/bin:$PATH # use BSD install(1) instead of coreutils and make(1) instead of GNU Make
-    cp -vr ${tet} test/tet/tet3.8
-    chmod -R a+w test/tet/tet3.8
-    make libelf
-  '';
-
-  installPhase = ''
-    cp -vr libelf $out
-    cp -vr common/. $out/
-  '';
-
-  meta = {
-    description = "Essential compilation tools and libraries for building and analyzing ELF based program images";
-
-    homepage = "https://sourceforge.net/p/elftoolchain/wiki/Home/";
-
-    license = lib.licenses.bsd2;
-
-    platforms = lib.platforms.freebsd;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index fd3679aa8f63..4002146d4d5c 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, fetchurl, autoreconfHook, gettext, netbsd
+, fetchurl, autoreconfHook, gettext, freebsd, netbsd
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -42,11 +42,14 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs =
-    (if stdenv.hostPlatform.isNetBSD then [ netbsd.gencat ] else [ gettext ])
+    (if stdenv.hostPlatform.isFreeBSD then [ freebsd.gencat ]
+     else if stdenv.hostPlatform.isNetBSD then [ netbsd.gencat ]
+     else [ gettext ])
        # Need to regenerate configure script with newer version in order to pass
-       # "mr_cv_target_elf=yes", but `autoreconfHook` brings in `makeWrapper`
-       # which doesn't work with the bootstrapTools bash, so can only do this
-       # for cross builds when `stdenv.shell` is a newer bash.
+       # "mr_cv_target_elf=yes" and determine integer sizes correctly when
+       # cross-compiling, but `autoreconfHook` brings in `makeWrapper` which
+       # doesn't work with the bootstrapTools bash, so can only do this for
+       # cross builds when `stdenv.shell` is a newer bash.
     ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) autoreconfHook;
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87fc70d7834a..be0dd4c3ca43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20796,9 +20796,7 @@ with pkgs;
 
   libedit = callPackage ../development/libraries/libedit { };
 
-  libelf = if stdenv.isFreeBSD
-  then callPackage ../development/libraries/libelf-freebsd { }
-  else callPackage ../development/libraries/libelf { };
+  libelf = callPackage ../development/libraries/libelf { };
 
   libelfin = callPackage ../development/libraries/libelfin { };
 
