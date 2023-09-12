From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] Linux work: hopefully resolve the bootstrap; make iconv builtin again
Date: Tue, 12 Sep 2023 18:29:18 +0000
Message-ID: <254801.patch.70f546b7854a@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/70f546b7854a9ca1d7dcb89509e9ed9be3ca5095
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/bintools-wrapper/default.nix |  2 ++
 pkgs/os-specific/bsd/freebsd/libc.nix          |  3 ++-
 pkgs/stdenv/freebsd/default.nix                | 18 +++++++++---------
 pkgs/tools/archivers/gnutar/default.nix        |  5 ++---
 pkgs/top-level/all-packages.nix                |  2 +-
 5 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index fd2851478f27..68cf01e7c4bb 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -332,6 +332,8 @@ stdenv.mkDerivation {
 
     + optionalString stdenv.targetPlatform.isFreeBSD ''
       echo "-rpath ${libc_lib}/lib" >> $out/nix-support/libc-ldflags
+      # TODO is this the right place to put this flag?
+      echo "--allow-shlib-undefined" >> $out/nix-support/libc-ldflags
     ''
 
     ##
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 5281cda894c5..cc8d7fcbd286 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -4,6 +4,7 @@ mkDerivation rec {
   pname = "libc";
   path = "lib/libc";
   extraPaths = [
+    "lib/libc_nonshared"
     "etc/group"
     "etc/master.passwd"
     "etc/shells"
@@ -88,7 +89,7 @@ mkDerivation rec {
   MK_SYMVER = "yes";
   MK_SSP = "yes";
   MK_NLS = "yes";
-  MK_ICONV = "no"; # TODO make srctop
+  MK_ICONV = "yes"; # TODO make srctop
   MK_NS_CACHING = "yes";
   MK_INET6_SUPPORT = "yes";
   MK_HESIOD = "yes";
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 5a32121522dc..0463e22e5bf8 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -7,28 +7,28 @@ let inherit (localSystem) system;
   all-bootstrap-urls-table = {
     x86_64-freebsd14 = {
       bash = {
-        url = "http://192.168.1.9:8000/7xqibz202wnpcq20l9hzkpd6blb8rn0m-x86_64-freebsd14-bash";
-        hash = "sha256-7f+JfrtJGy3SVyppr9T7SaH4WkjFFjonFwPZkx34/mU=";
+        url = "http://192.168.1.9:8000/l061q8ma9v26aycp2dqd6zi4gd2hsjj8-x86_64-freebsd14-bash";
+        hash = "sha256-50yIgmIuJ/2tqYzw4e67j6aJPPiEuARyh+LseTVn+k8=";
       };
       mkdir = {
-        url = "http://192.168.1.9:8000/ajb03wdfzmrr29620v37ixgmmbsazqbk-x86_64-freebsd14-mkdir";
+        url = "http://192.168.1.9:8000/whg0nzjw8dxq0yxmgr51l0z4z15irxyi-x86_64-freebsd14-mkdir";
         hash = "sha256-Wje9u9mz5kiTNSoPvmvgGwxQRgLnBM+26jPadbUTkpg=";
       };
       tar = {
-        url = "http://192.168.1.9:8000/mx3d5y48y1xvr7q0hs7f78sxr0rrcpsg-x86_64-freebsd14-tar";
-        hash = "sha256-FtPeqH/IHNmBT9rEzHv9EDOah6VivW9wd7O5x2fMpdE=";
+        url = "http://192.168.1.9:8000/ixr9arqja0vfngnk2jyv622cjllzjvl9-x86_64-freebsd14-tar";
+        hash = "sha256-jpgjjfqsBA/a9St02DQpvO1NVt3Gmzgl8ch5n2yxNg8=";
       };
       unxz = {
-        url = "http://192.168.1.9:8000/0g3qxarqw5fxk149ly3ig57xwl1avy5j-x86_64-freebsd14-unxz";
+        url = "http://192.168.1.9:8000/zmnmsazl5iis7mwx7s732lr7kln7z7sj-x86_64-freebsd14-unxz";
         hash = "sha256-yVPhB2tOwGP5aieKTJw+bXdNaM2ye8foo9SJkU3bgEY=";
       };
       chmod = {
-        url = "http://192.168.1.9:8000/gj7mlcl06zf7ryy880cjifm30hq5yjx1-x86_64-freebsd14-chmod";
+        url = "http://192.168.1.9:8000/zka0x4qbbhnwnxakhhvf2aa8nafr2n41-x86_64-freebsd14-chmod";
         hash = "sha256-01dHQyHH4xnnMTgKgYFN2ksgXhhnub6fBrgUFSYjRJ0=";
       };
       bootstrapFiles = {
-        url = "http://192.168.1.9:8000/sp8hl7xmzscm9498npa41czq97q2ghyg-x86_64-freebsd14-bootstrap-files.tar.xz";
-        hash = "sha256-39yv6WfQv0Nno4O72jXmYFaGgTa8xxQcB1j3GIrCQvM=";
+        url = "http://192.168.1.9:8000/l1g2abvb9c7pbm4nsry2dzvf2g7bilgq-x86_64-freebsd14-bootstrap-files.tar.xz";
+        hash = "sha256-HIByWzTeSkT1+bS1lFhYOib5TZUP0gPw8s4G+h1jv+Q=";
       };
     };
   };
diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
index 08df92007a68..bbb2fa46ba8c 100644
--- a/pkgs/tools/archivers/gnutar/default.nix
+++ b/pkgs/tools/archivers/gnutar/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, autoreconfHook, acl, libintl, libiconv }:
+{ lib, stdenv, fetchurl, autoreconfHook, acl, libintl }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
 # cannot use fetchpatch! All mutable patches (generated by GitHub or
@@ -37,8 +37,7 @@ stdenv.mkDerivation rec {
   #    _main in tar.o
   #  ld: symbol(s) not found for architecture x86_64
   buildInputs = lib.optional stdenv.isLinux acl
-  ++ lib.optional stdenv.isDarwin libintl
-  ++ lib.optional stdenv.isFreeBSD libiconv;
+  ++ lib.optional stdenv.isDarwin libintl;
 
   # May have some issues with root compilation because the bootstrap tool
   # cannot be used as a login shell for now.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 871468636273..fb2e2b450dbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23187,7 +23187,7 @@ with pkgs;
   # We also provide `libiconvReal`, which will always be a standalone libiconv,
   # just in case you want it regardless of platform.
   libiconv =
-    if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" "nblibc" "wasilibc" ]
+    if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" "nblibc" "wasilibc" "fblibc" ]
       then libcIconv (if stdenv.hostPlatform != stdenv.buildPlatform
           then libcCross
         else if stdenv.cc.nativeLibc
