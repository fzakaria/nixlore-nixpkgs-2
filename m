From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] htop: add test with expect
Date: Fri, 25 Feb 2022 15:50:31 +0000
Message-ID: <161853.patch.bf036e682f76@nixpkgs.nixlore.dev>
In-Reply-To: <161853@nixpkgs.nixlore.dev>
References: <161853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161853/commits/bf036e682f7621bdcce2db73918f58da35062517
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/htop/default.nix          |  4 +-
 pkgs/tools/system/htop/test-with-expect.nix | 42 +++++++++++++++++++++
 2 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/system/htop/test-with-expect.nix

diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
index 26d10d1278da..57caaccfb090 100644
--- a/pkgs/tools/system/htop/default.nix
+++ b/pkgs/tools/system/htop/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, stdenv, autoreconfHook
+{ lib, fetchFromGitHub, stdenv, autoreconfHook, callPackage
 , ncurses
 , IOKit
 , sensorsSupport ? stdenv.isLinux, lm_sensors
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
       ${optionalPatch systemdSupport "${systemd}/lib/libsystemd.so"}
     '';
 
+  passthru.tests.expect = callPackage ./test-with-expect.nix { };
+
   meta = {
     description = "An interactive process viewer for Linux";
     homepage = "https://htop.dev";
diff --git a/pkgs/tools/system/htop/test-with-expect.nix b/pkgs/tools/system/htop/test-with-expect.nix
new file mode 100644
index 000000000000..d162a00ce3a0
--- /dev/null
+++ b/pkgs/tools/system/htop/test-with-expect.nix
@@ -0,0 +1,42 @@
+{ htop, expect, runCommand, writeScript, runtimeShell }:
+
+let expect-script = writeScript "expect-script" ''
+  #!${expect}/bin/expect -f
+
+  # Load htop
+  spawn htop
+  expect "Load average"
+
+  # Load help (F1).
+  send "\033OP"
+  expect "htop ${htop.version}"
+  send "q"
+
+  # Filter processes.
+  send "\\sleep 123"
+  expect "sleep 123456"
+  send "\n"
+
+  send "k"
+  expect "Send signal"
+  send "\n"
+
+  sleep 2
+  send "q"
+  expect eof
+''; in
+runCommand "htop-test-expect"
+{
+  nativeBuildInputs = [ htop expect ];
+  passthru = { inherit expect-script; };
+} ''
+  # Process to manipulate.
+  sleep 123456 &
+
+  pid=$!
+  expect -f ${expect-script}
+
+  # Process should be killed.
+  ! kill -0 $pid
+  touch $out
+''
