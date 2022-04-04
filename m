From: "Tomas Morstein" <tomas.morstein@idea.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] yottadb: use ASAN while running tests
Date: Mon, 04 Apr 2022 18:52:01 +0000
Message-ID: <167220.patch.2ad50c04ab7d@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/2ad50c04ab7de16671d8366450e7d5279fabcd58
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/yottadb.nix              | 129 ++++++++++++++++-----------
 pkgs/development/yottadb/default.nix |  31 +++++--
 2 files changed, 101 insertions(+), 59 deletions(-)

diff --git a/nixos/tests/yottadb.nix b/nixos/tests/yottadb.nix
index 8460470ce40e..b8568e75ea4e 100644
--- a/nixos/tests/yottadb.nix
+++ b/nixos/tests/yottadb.nix
@@ -1,27 +1,31 @@
 import ./make-test-python.nix ({ pkgs, ...} :
 let
-    ydbTestRtn = pkgs.writeText "ydbTest.m" ''
-      writeDb N I F I=0:1:100 S ^ydbTest(I)=$J
-        ZHALT $G(^ydbTest($R(100)))'=$J
-      checkProcName N F,X S F="/proc/self/comm" O F U F R X U 0 C F
-        ZHALT X'="yottadb"
-      checkHelp
-        ; gtmhelp is readonly (Nix store), but why can't we just read it?
-        ; Let's move gtmhelp to /tmp for our tests:
-        ZSY "cp $ydb_dist/gtmhelp.* /tmp/"
-        ; And update `gld` to point to a new `dat` copy:
-        ZSY "env ydb_gbldir=/tmp/gtmhelp.gld $ydb_dist/gde change -segment DEFAULT -file=/tmp/gtmhelp.dat"
-        ;
-        S $zgbldir="/tmp/gtmhelp.gld"
-        I $ZSYSLOG("DATA-ON-HELP="_$D(^HELP))
-        ZHALT $O(^HELP(""))'="s"
-    '';
-    ydbTestGde = pkgs.writeText "ydbtest.gde" ''
-      C -S DEFAULT -F=/tmp/ydbtest.dat
-      VER
-      SH
-      EX
-    '';
+  ydbWithAsan = pkgs.yottadb.overrideAttrs (_prev: {
+    enableAsan = true;
+  });
+  ydbTestRtn = pkgs.writeText "ydbTest.m" ''
+    writeDb N I F I=0:1:100 S ^ydbTest(I)=$J
+      ZHALT $G(^ydbTest($R(100)))'=$J
+    checkProcName N F,X S F="/proc/self/comm" O F U F R X U 0 C F
+      ZHALT X'="yottadb"
+    checkHelp
+      ; gtmhelp is readonly (Nix store), but why can't we just read it?
+      ; Let's move gtmhelp to /tmp for our tests:
+      ZSY "cp $ydb_dist/gtmhelp.* /tmp/"
+      ; And update `gld` to point to a new `dat` copy:
+      ZSY "env ydb_gbldir=/tmp/gtmhelp.gld $ydb_dist/gde change -segment DEFAULT -file=/tmp/gtmhelp.dat"
+      ;
+      S $zgbldir="/tmp/gtmhelp.gld"
+      I $ZSYSLOG("DATA-ON-HELP="_$D(^HELP))
+      ZHALT $O(^HELP(""))'="s"
+  '';
+  ydbTestGde = pkgs.writeText "ydbtest.gde" ''
+    C -S DEFAULT -F=/tmp/ydbtest.dat
+    VER
+    SH
+    EX
+  '';
+  testJnl = "/tmp/test.mjl";
 in {
   name = "yottadb";
   meta = with pkgs.lib.maintainers; {
@@ -29,14 +33,18 @@ in {
   };
 
   nodes = {
-    machine = { pkgs, ... }: {
-      programs.yottadb.enable = true;
+    ydbvm = { pkgs, ... }: {
+      programs.yottadb = {
+        enable = true;
+        package = ydbWithAsan;
+      };
       environment = {
-        systemPackages = [ pkgs.yottadb ];
+        systemPackages = [ ydbWithAsan pkgs.lsof ];
         variables = {
-          ydb_routines = "${pkgs.yottadb}/lib/libyottadbutil-utf8.so /tmp/";
+          ydb_routines = "${ydbWithAsan}/lib/libyottadbutil-utf8.so /tmp/";
           ydb_gbldir = "/tmp/ydbtest.gld";
-          ydb_dist = "${pkgs.yottadb}/dist";
+          ydb_dist = "${ydbWithAsan}/dist";
+          ASAN_OPTIONS = ydbWithAsan.asanOptions;
         };
       };
     };
@@ -47,45 +55,62 @@ in {
 
     start_all()
 
-    machine.succeed("gde @${ydbTestGde}")
-    machine.succeed("mupip create")
-    machine.succeed("cp ${ydbTestRtn} /tmp/ydbTest.m")
-    machine.succeed("yottadb -r checkProcName^ydbTest")
-    machine.succeed("yottadb -r writeDb^ydbTest")
+    ydbvm.succeed("gde @${ydbTestGde}")
+    ydbvm.succeed("mupip create")
+    ydbvm.succeed("cp ${ydbTestRtn} /tmp/ydbTest.m")
+    ydbvm.succeed("yottadb -r checkProcName^ydbTest")
+    ydbvm.succeed("yottadb -r writeDb^ydbTest")
 
-    machine.succeed("test $(stat -L -c %a ${pkgs.yottadb.ydbSecRunDir}/gtmsecshr) -eq 4555")
-    machine.succeed("test $(stat -L -c %a ${pkgs.yottadb.ydbSecRunDir}/gtmsecshrdir) -eq 0500")
-    machine.succeed("test $(stat -L -c %a ${pkgs.yottadb.ydbSecRunDir}/gtmsecshrdir/gtmsecshr) -eq 4500")
+    ydbvm.succeed("test $(stat -L -c %a ${ydbWithAsan.ydbSecRunDir}/gtmsecshr) -eq 4555")
+    ydbvm.succeed("test $(stat -L -c %a ${ydbWithAsan.ydbSecRunDir}/gtmsecshrdir) -eq 0500")
+    ydbvm.succeed("test $(stat -L -c %a ${ydbWithAsan.ydbSecRunDir}/gtmsecshrdir/gtmsecshr) -eq 4500")
 
     def getSyslogTs():
       _ts = datetime.utcnow().strftime("%Y-%m-%d %H:%M:%S.%f")
       # For some reason, utcnow gives ~1.5s more than journalctl timestamp
-      machine.succeed("sleep 2")
+      ydbvm.succeed("sleep 2")
       return _ts
 
+    # Test manual `gtmsecshr` start using full absolute path
     ts = getSyslogTs()
-    machine.succeed("${pkgs.yottadb.ydbSecRunDir}/gtmsecshr")
-    machine.fail("journalctl --no-pager -S '%s' -g 'E-SECSHR'" % ts)
-    machine.succeed("journalctl --no-pager -S '%s' -g 'I-GTMSECSHRDMNSTARTED'" % ts)
+    ydbvm.succeed("${ydbWithAsan.ydbSecRunDir}/gtmsecshr")
+    ydbvm.fail("journalctl --no-pager -S '%s' -g 'E-SECSHR'" % ts)
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'I-GTMSECSHRDMNSTARTED'" % ts)
+    ydbvm.succeed("ls -la ${ydbWithAsan.ydbSecRunDir}/gtmsecshrdir/")
+    ydbvm.succeed("lsof -p \"$(pgrep gtmsecshr)\" | grep /ydb_secshr")
+    ydbvm.succeed("test -S /tmp/ydb_secshr$(journalctl --no-pager -S '%s' -g 'I-GTMSECSHRDMNSTARTED' | sed 's,.*key: 0x\\([0-9A-F]*\\)).*,\\1,g')" % ts)
 
     ts = getSyslogTs()
-    machine.succeed("yottadb -r checkHelp^ydbTest")
-    machine.succeed("journalctl --no-pager -S '%s' -g 'DATA-ON-HELP=11'" % ts)
+    ydbvm.succeed("yottadb -r checkHelp^ydbTest")
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'DATA-ON-HELP=11'" % ts)
 
     ts = getSyslogTs()
-    machine.succeed("mupip extend -b=1024 DEFAULT")
-    machine.succeed("journalctl --no-pager -S '%s' -g 'I-DBFILEXT'" % ts)
-    machine.succeed("mupip reorg -region DEFAULT -fill_factor=100 -index_fill_factor=100 -truncate")
-    machine.succeed("journalctl --no-pager -S '%s' -g 'I-MUTRUNCSUCCESS'" % ts)
+    ydbvm.succeed("mupip extend -b=1024 DEFAULT")
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'I-DBFILEXT'" % ts)
+    ydbvm.succeed("mupip reorg -region DEFAULT -fill_factor=100 -index_fill_factor=100 -truncate")
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'I-MUTRUNCSUCCESS'" % ts)
     integLog = "/tmp/mupip-integ.log"
-    machine.succeed("mupip integ -region DEFAULT 2>&1 | tee %s" % integLog)
-    machine.succeed("grep -q 'No errors detected' %s" % integLog)
+    ydbvm.succeed("mupip integ -region DEFAULT 2>&1 | tee %s" % integLog)
+    ydbvm.succeed("grep -q 'No errors detected' %s" % integLog)
 
-    # NOTE: gtmsecshr blocks shutdown for some reason, and killing it
-    # makes the test vm shutdown faster...
-    machine.succeed("${pkgs.yottadb.ydbSecRunDir}/gtmsecshr STOP")
-    machine.succeed("pkill gtmsecshr")
+    ts = getSyslogTs()
+    ydbvm.succeed("mupip stop 0$(pgrep gtmsecshr)")
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'I-MUPIPSIG, STOP'" % ts)
+    ydbvm.fail("pgrep gtmsecshr")
+
+    # Test automatic `gtmsecshr` start and correct operation
+    ts = getSyslogTs()
+    ydbvm.succeed("mupip set -journal=enable,on,before,fi=${testJnl} -reg DEFAULT")
+    ydbvm.succeed("yottadb -r writeDb^ydbTest")
+    ydbvm.succeed("mupip journal -extract -noverify -detail -forward -fences=none ${testJnl}")
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'I-GTMSECSHRDMNSTARTED'" % ts)
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'I-GTMSECSHRUPDDBHDR'" % ts)
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'updated for open'" % ts)
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'updated for close'" % ts)
+    ydbvm.succeed("mupip stop 0$(pgrep gtmsecshr)")
+    ydbvm.succeed("journalctl --no-pager -S '%s' -g 'I-MUPIPSIG, STOP'" % ts)
+    ydbvm.fail("pgrep gtmsecshr")
 
-    machine.shutdown()
+    ydbvm.shutdown()
   '';
 })
diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
index 4ded101d7995..00b14f36a17b 100644
--- a/pkgs/development/yottadb/default.nix
+++ b/pkgs/development/yottadb/default.nix
@@ -15,6 +15,7 @@
   libxcrypt,
   icu,
   ncurses,
+  readline,
   openssl,
   pkg-config,
   tcsh,
@@ -25,23 +26,23 @@
 # To test this package, go to $NIXPKGS/nixos/tests and run:
 #   $ $(nix-build -A driverInteractive yottadb.nix)/bin/nixos-test-driver -I
 #   >>> test_script()
+#
+# Or non-interactive:
+#   $ $(nix-build -A driver yottadb.nix)/bin/nixos-test-driver
 
 stdenv.mkDerivation rec {
   pname = "yottadb";
-  version = "1.38";
+  version = "1.38-git-8c7f5808";
 
   src = fetchFromGitLab {
     owner = "YottaDB";
     repo = "DB/YDB";
-    rev = "r${version}";
+    # rev = "r${version}";
+    rev = "8c7f5808a019fc6a9de21a0739a02eb29b752188";
     leaveDotGit = true;
-    hash = "sha256-k6kAIdPW75cqdT+dXqjlS8TpT2NjQYBTceDzMvWD/oE=";
+    hash = "sha256-sXzHZJ8MXxZwiRT27FKVRrCx/jF4ZA78L/hnoGPIzDE=";
   };
 
-  patches = [
-    ./01-gtmsecshr-relocate.patch
-  ];
-
   NIX_CFLAGS_COMPILE = "-DYDB_EXTERNAL_SECSHR_PARENT_DIR=\"${ydbSecRunDir}\"";
 
   enableParallelBuilding = true;
@@ -52,6 +53,7 @@ stdenv.mkDerivation rec {
     icu.dev
     makeWrapper
     ncurses
+    readline
     pkg-config
     tcsh
     zlib
@@ -72,6 +74,18 @@ stdenv.mkDerivation rec {
   # Do not modify the git repo in any way!
   dontFixCmake = true;
 
+  enableAsan = false;
+
+  asanOptions = lib.concatStringsSep ":"
+    (lib.mapAttrsToList (x: y: "${x}=${if y then "1" else "0"}") {
+      detect_leaks = false;
+      disable_coredump = false;
+      unmap_shadow_on_exit = true;
+      abort_on_error = true;
+    });
+
+  cmakeFlags = if enableAsan then [ "-DENABLE_ASAN=ON" ] else [];
+
   preConfigure = ''
     # The following cannot be passed to cmakeFlags directly due
     # to variable substitution
@@ -121,6 +135,9 @@ stdenv.mkDerivation rec {
     # of `ydbinstall` and `configure` scripts while
     # adding Nix-specific changes on top of that.
 
+    # Only applicable when built with enableAsan=true
+    export ASAN_OPTIONS="${asanOptions}"
+
     mkdir -p $out/bin $out/lib $out/dist/utf8
     mkdir -p $out/lib/pkgconfig $out/include
 
