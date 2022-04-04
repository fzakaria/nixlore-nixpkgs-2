From: "Tomas Morstein" <nix@fooboo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] yottadb: update r1.34 to r1.36
Date: Mon, 04 Apr 2022 18:51:56 +0000
Message-ID: <167220.patch.397c6d97cef9@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/397c6d97cef932a900e3112305b7681671a00082
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/yottadb.nix              | 12 ++++++++----
 pkgs/development/yottadb/default.nix | 18 ++++++------------
 2 files changed, 14 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/yottadb.nix b/nixos/tests/yottadb.nix
index f52132a36ac2..9c17130acf37 100644
--- a/nixos/tests/yottadb.nix
+++ b/nixos/tests/yottadb.nix
@@ -5,7 +5,14 @@ let
         ZHALT $G(^ydbTest($R(100)))'=$J
       checkProcName N F,X S F="/proc/self/comm" O F U F R X U 0 C F
         ZHALT X'="yottadb"
-      checkHelp S $zgbldir="$ydb_dist/gtmhelp.gld"
+      checkHelp
+        ; gtmhelp is readonly (Nix store), but why can't we just read it?
+        ; Let's move gtmhelp to /tmp for our tests:
+        ZSY "cp $ydb_dist/gtmhelp.* /tmp/"
+        ; And update `gld` to point to a new `dat` copy:
+        ZSY "env ydb_gbldir=/tmp/gtmhelp.gld $ydb_dist/gde change -segment DEFAULT -file=/tmp/gtmhelp.dat"
+        ;
+        S $zgbldir="/tmp/gtmhelp.gld"
         I $ZSYSLOG("DATA-ON-HELP="_$D(^HELP))
         ZHALT $O(^HELP(""))'="s"
     '';
@@ -61,10 +68,7 @@ in {
     machine.succeed("journalctl --no-pager -S '%s' -g 'I-GTMSECSHRDMNSTARTED'" % ts)
 
     ts = getSyslogTs()
-    # Expect SECSHRSRV to fail because GTMHELP is read-only (Nix Store),
-    # but we're still fine to read it...
     machine.succeed("yottadb -r checkHelp^ydbTest")
-    machine.succeed("journalctl --no-pager -S '%s' -g 'W-GTMSECSHRSRVFID'" % ts)
     machine.succeed("journalctl --no-pager -S '%s' -g 'DATA-ON-HELP=11'" % ts)
 
     ts = getSyslogTs()
diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
index cad820434c5b..12fb974b55bf 100644
--- a/pkgs/development/yottadb/default.nix
+++ b/pkgs/development/yottadb/default.nix
@@ -28,14 +28,14 @@
 
 stdenv.mkDerivation rec {
   pname = "yottadb";
-  version = "1.34";
+  version = "1.36";
 
   src = fetchFromGitLab {
     owner = "YottaDB";
     repo = "DB/YDB";
     rev = "r${version}";
     leaveDotGit = true;
-    hash = "sha256-i9kK2TsOaMpEMFpyQ1OCpF/cl/DHwEqgBtPNgyPHzPY=";
+    hash = "sha256-8KAvCkMvUyDU1xU+g94/YwHEQpM8249c8qF1GrPqFBA=";
   };
 
   enableParallelBuilding = true;
@@ -227,20 +227,14 @@ stdenv.mkDerivation rec {
         -e s,@@YDB_LIBDIR@@,$out/lib,g \
         ${yottadbPkgConfigTemplate} > $out/lib/pkgconfig/yottadb.pc
 
-    # NOTE: This should not be needed starting from r1.36, see
-    # the following issue: https://gitlab.com/YottaDB/DB/YDB/-/issues/491
-    faketty () {
-      script -qefc "$(printf "%q " "$@")" /dev/null
-    }
-
     # Embed source to OBJs, so that we can drop SRCs
     export ydb_compile="-embed_source -noignore"
 
     # Build M-mode dist
     export ydb_dist=$out/dist ydb_chset=M
     cd $ydb_dist
-    faketty $out/bin/yottadb -r %XCMD 'zhalt $s($zyre["r${version}":0,1:127)&$s($zch="M":0,1:126)'
-    faketty $out/bin/yottadb -r %XCMD 'd SILENT^%RSEL("*","SRC") s x="" f  s x=$o(%ZR(x)) q:x=""  w "["_$zch_"] Building "_x_" ...",! zl $tr(x,"%","_")'
+    $out/bin/yottadb -r %XCMD 'zhalt $s($zyre["r${version}":0,1:127)&$s($zch="M":0,1:126)'
+    $out/bin/yottadb -r %XCMD 'd SILENT^%RSEL("*","SRC") s x="" f  s x=$o(%ZR(x)) q:x=""  w "["_$zch_"] Building "_x_" ...",! zl $tr(x,"%","_")'
 
     # Build UTF8-mode dist
     for rtn in *.m *.gld *.dat ; do
@@ -248,8 +242,8 @@ stdenv.mkDerivation rec {
     done
     unset ydb_chset ydb_icu_version ydb_dist
     cd $out/dist/utf8
-    faketty $out/bin/yottadb -r %XCMD 'zhalt $s($zyre["$r{version}":0,1:127)&$s($zch="UTF-8":0,1:126)'
-    faketty $out/bin/yottadb -r %XCMD 'd SILENT^%RSEL("*","SRC") s x="" f  s x=$o(%ZR(x)) q:x=""  w "["_$zch_"] Building "_x_" ...",! zl $tr(x,"%","_")'
+    $out/bin/yottadb -r %XCMD 'zhalt $s($zyre["$r{version}":0,1:127)&$s($zch="UTF-8":0,1:126)'
+    $out/bin/yottadb -r %XCMD 'd SILENT^%RSEL("*","SRC") s x="" f  s x=$o(%ZR(x)) q:x=""  w "["_$zch_"] Building "_x_" ...",! zl $tr(x,"%","_")'
 
     # Wipe SRCs as Nix is read-only and sets both .o and .m to the same mtime, so compiler tries to compile all the time, but cannot write
     rm -f $out/dist/*.m $out/dist/utf8/*.m
