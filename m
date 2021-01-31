From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.hfs: remove from Libsystem and mark broken
Date: Sun, 31 Jan 2021 13:27:11 +0000
Message-ID: <111468.patch.c7c984301535@nixpkgs.nixlore.dev>
In-Reply-To: <111468@nixpkgs.nixlore.dev>
References: <111468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111468/commits/c7c98430153549c06c2151b2302a7efe1a29a96b
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hfs was introduced in e6f7f2928f6 (#47678), but it seems nobody will needs its pure
headers. We drop it from Libsystem.
---
 .../Libsystem/default.nix                     |  4 +--
 .../Libsystem/headers.txt                     | 30 -------------------
 .../darwin/apple-source-releases/default.nix  |  2 --
 .../apple-source-releases/hfs/default.nix     |  3 +-
 4 files changed, 4 insertions(+), 35 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
index 2c98dd35e39d..e199cf970750 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
@@ -1,7 +1,7 @@
 { lib, appleDerivation, cpio, xnu, Libc, Libm, libdispatch, cctools, Libinfo
 , dyld, Csu, architecture, libclosure, CarbonHeaders, ncurses, CommonCrypto
 , copyfile, removefile, libresolv, Libnotify, libplatform, libpthread
-, mDNSResponder, launchd, libutil, hfs, darling, darwin-stubs }:
+, mDNSResponder, launchd, libutil, darling, darwin-stubs }:
 
 appleDerivation {
   dontBuild = true;
@@ -23,7 +23,7 @@ appleDerivation {
                ${libclosure} ${CarbonHeaders} ${libdispatch} ${ncurses.dev} \
                ${CommonCrypto} ${copyfile} ${removefile} ${libresolv} \
                ${Libnotify} ${libplatform} ${mDNSResponder} ${launchd} \
-               ${libutil} ${libpthread} ${hfs}; do
+               ${libutil} ${libpthread}; do
       (cd $dep/include && find . -name '*.h' | cpio -pdm $out/include)
     done
 
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/headers.txt b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/headers.txt
index 09b0ab410459..bc268e76ec8d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/headers.txt
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/headers.txt
@@ -518,36 +518,6 @@ gethostuuid_private.h
 getopt.h
 glob.h
 grp.h
-hfs/BTreeScanner.h
-hfs/BTreesInternal.h
-hfs/BTreesPrivate.h
-hfs/CatalogPrivate.h
-hfs/FileMgrInternal.h
-hfs/HFSUnicodeWrappers.h
-hfs/UCStringCompareData.h
-hfs/hfs.h
-hfs/hfs_alloc_trace.h
-hfs/hfs_attrlist.h
-hfs/hfs_btreeio.h
-hfs/hfs_catalog.h
-hfs/hfs_cnode.h
-hfs/hfs_cprotect.h
-hfs/hfs_dbg.h
-hfs/hfs_endian.h
-hfs/hfs_extents.h
-hfs/hfs_format.h
-hfs/hfs_fsctl.h
-hfs/hfs_hotfiles.h
-hfs/hfs_iokit.h
-hfs/hfs_journal.h
-hfs/hfs_kdebug.h
-hfs/hfs_key_roll.h
-hfs/hfs_macos_defs.h
-hfs/hfs_mount.h
-hfs/hfs_quota.h
-hfs/hfs_unistr.h
-hfs/kext-config.h
-hfs/rangelist.h
 i386/_limits.h
 i386/_mcontext.h
 i386/_param.h
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 234349315421..59dbdc159d4c 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -264,7 +264,6 @@ let
     libresolv       = applePackage "libresolv"         "osx-10.12.6"     "077j6ljfh7amqpk2146rr7dsz5vasvr3als830mgv5jzl7l6vz88" {};
     Libsystem       = applePackage "Libsystem"         "osx-10.12.6"     "1082ircc1ggaq3wha218vmfa75jqdaqidsy1bmrc4ckfkbr3bwx2" {
       libutil = pkgs.darwin.libutil.override { headersOnly = true; };
-      hfs = pkgs.darwin.hfs.override { headersOnly = true; };
     };
     libutil         = applePackage "libutil"           "osx-10.12.6"     "0lqdxaj82h8yjbjm856jjz9k2d96k0viimi881akfng08xk1246y" {};
     libunwind       = applePackage "libunwind"         "osx-10.12.6"     "0miffaa41cv0lzf8az5k1j1ng8jvqvxcr4qrlkf3xyj479arbk1b" {};
@@ -273,7 +272,6 @@ let
     ppp             = applePackage "ppp"               "osx-10.12.6"     "1kcc2nc4x1kf8sz0a23i6nfpvxg381kipi0qdisrp8x9z2gbkxb8" {};
     removefile      = applePackage "removefile"        "osx-10.12.6"     "0jzjxbmxgjzhssqd50z7kq9dlwrv5fsdshh57c0f8mdwcs19bsyx" {};
     xnu             = applePackage "xnu"               "osx-10.12.6"     "1sjb0i7qzz840v2h4z3s4jyjisad4r5yyi6sg8pakv3wd81i5fg5" {};
-    hfs             = applePackage "hfs"               "osx-10.12.6"     "1mj3xvqpq1mgd80b6kl1s04knqnap7hccr0gz8rjphalq14rbl5g" {};
     Librpcsvc       = applePackage "Librpcsvc"         "osx-10.11.6"     "1zwfwcl9irxl1dlnf2b4v30vdybp0p0r6n6g1pd14zbdci1jcg2k" {};
     adv_cmds        = applePackage "adv_cmds"          "osx-10.11.6"    "12gbv35i09aij9g90p6b3x2f3ramw43qcb2gjrg8lzkzmwvcyw9q" {};
     basic_cmds      = applePackage "basic_cmds"        "osx-10.11.6"     "0hvab4b1v5q2x134hdkal0rmz5gsdqyki1vb0dbw4py1bqf0yaw9" {};
diff --git a/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix b/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
index 58bac765a959..14b50c346ae3 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
@@ -41,7 +41,8 @@ appleDerivation {
 
   meta = {
     # Seems nobody wants its binary, so we didn't implement building.
-    broken = !headersOnly;
+    # TODO: nobody wants its headers too, we may drop this package completely.
+    broken = true;
     platforms = lib.platforms.darwin;
   };
 }
