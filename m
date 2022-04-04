From: "Tomas Morstein" <nix@fooboo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] yottadb: add a basic test script
Date: Mon, 04 Apr 2022 18:51:54 +0000
Message-ID: <167220.patch.f8a43bdf54a3@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/f8a43bdf54a319fc2033816a93b45ede08885bf0
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/yottadb.nix   | 44 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/yottadb.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2cbb454391a2..c05dc15b9c8b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1192,6 +1192,7 @@ in {
   yabar = handleTest ./yabar.nix {};
   ydotool = handleTest ./ydotool.nix {};
   yggdrasil = handleTest ./yggdrasil.nix {};
+  yottadb = handleTest ./yottadb.nix {};
   your_spotify = handleTest ./your_spotify.nix {};
   zammad = handleTest ./zammad.nix {};
   zenohd = handleTest ./zenohd.nix {};
diff --git a/nixos/tests/yottadb.nix b/nixos/tests/yottadb.nix
new file mode 100644
index 000000000000..fa96191bb485
--- /dev/null
+++ b/nixos/tests/yottadb.nix
@@ -0,0 +1,44 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+let
+    ydbTestRtn = pkgs.writeText "ydbTest.m" ''
+      ydbTest
+        D ^%FREECNT
+        N I F I=0:1:100 S ^ydbTest(I)=$J
+        ZHALT $S($G(^ydbTest($R(100)))=$J:0,1:127)
+    '';
+    ydbTestGde = pkgs.writeText "ydbtest.gde" ''
+      C -S DEFAULT -F=/tmp/ydbtest.dat
+      VER
+      SH
+      EX
+    '';
+in {
+  name = "yottadb";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ztmr ];
+  };
+
+  nodes = {
+    machine = { pkgs, ... }: {
+      programs.yottadb.enable = true;
+      environment = {
+        systemPackages = [ pkgs.yottadb ];
+        variables = {
+          ydb_routines = "${pkgs.yottadb}/lib/libyottadbutil-utf8.so /tmp/";
+          ydb_gbldir = "/tmp/ydbtest.gld";
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.succeed("gde @${ydbTestGde}")
+    machine.succeed("mupip create")
+    machine.succeed("cp ${ydbTestRtn} /tmp/ydbTest.m")
+    machine.succeed("yottadb -r ^ydbTest")
+
+    machine.shutdown()
+  '';
+})
