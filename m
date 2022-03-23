From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild: Start writing simple instrumentation & tests
Date: Wed, 23 Mar 2022 10:07:46 +0000
Message-ID: <165426.patch.5101753b5d89@nixpkgs.nixlore.dev>
In-Reply-To: <165426@nixpkgs.nixlore.dev>
References: <165426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165426/commits/5101753b5d8967a063ad800877068a7a10cbaa80
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to create a test suite for the branches of nixos-rebuild, so
the first step is making it print some decipherable json insetad of
arbitrary text strings.

Then we can use a python script to decode the json lines, and check
they match what we expect.

Currently the nixos-rebuild is still piped into the test script, it
should probably be called from the test … on the other hand, we need
to run the tests in VM setups anyway if we want to test anything that
is interesting.
---
 .../linux/nixos-rebuild/default.nix           |  3 +-
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 20 +++++++++++--
 .../linux/nixos-rebuild/tests/default.nix     | 14 +++++++++
 .../tests/nixos-rebuild-tests.py              | 30 +++++++++++++++++++
 4 files changed, 63 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/os-specific/linux/nixos-rebuild/tests/default.nix
 create mode 100644 pkgs/os-specific/linux/nixos-rebuild/tests/nixos-rebuild-tests.py

diff --git a/pkgs/os-specific/linux/nixos-rebuild/default.nix b/pkgs/os-specific/linux/nixos-rebuild/default.nix
index 58712835d60f..5b319aebd0b4 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/default.nix
+++ b/pkgs/os-specific/linux/nixos-rebuild/default.nix
@@ -3,6 +3,7 @@
 , coreutils
 , gnused
 , gnugrep
+, jq
 , nix
 , lib
 , nixosTests
@@ -19,7 +20,7 @@ substituteAll {
   nix_x86_64_linux = fallback.x86_64-linux;
   nix_i686_linux = fallback.i686-linux;
   nix_aarch64_linux = fallback.aarch64-linux;
-  path = lib.makeBinPath [ coreutils gnused gnugrep ];
+  path = lib.makeBinPath [ coreutils gnused gnugrep jq ];
 
   # run some a simple installer tests to make sure nixos-rebuild still works for them
   passthru.tests = {
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index a5f7f38b8043..3dc203d913aa 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -34,10 +34,15 @@ remoteSudo=
 verboseScript=
 # comma separated list of vars to preserve when using sudo
 preservedSudoVars=NIXOS_INSTALL_BOOTLOADER
+testInstrumented="$NIXOS_REBUILD_TEST_INSTRUMENTED"
 
 # log the given argument to stderr
 log() {
-    echo "$@" >&2
+    if [ -n "$testInstrumented" ]; then
+        jq '{ tag: "log", argv: $ARGS.positional }' --compact-output --null-input --args -- "$@" >&2
+    else
+        echo "$@" >&2
+    fi
 }
 
 while [ "$#" -gt 0 ]; do
@@ -156,13 +161,22 @@ fi
 # log the given argument to stderr if verbose mode is on
 logVerbose() {
     if [ -n "$verboseScript" ]; then
-      echo "$@" >&2
+        if [ -n "$testInstrumented" ]; then
+            jq '{ tag: "log_verbose", argv: $ARGS.positional }' --compact-output --null-input --args -- "$@" >&2
+        else
+            echo "$@" >&2
+        fi
     fi
 }
 
 # Run a command, logging it first if verbose mode is on
 runCmd() {
-    logVerbose "$" "$@"
+    # if we are instrumented for testing, print the command
+    if [ -n "$testInstrumented" ]; then
+        jq '{ tag: "run_command", argv: $ARGS.positional }' --compact-output --null-input --args -- "$@" >&2
+    else
+        logVerbose "$" "$@"
+    fi
     "$@"
 }
 
diff --git a/pkgs/os-specific/linux/nixos-rebuild/tests/default.nix b/pkgs/os-specific/linux/nixos-rebuild/tests/default.nix
new file mode 100644
index 000000000000..43e85dd9b262
--- /dev/null
+++ b/pkgs/os-specific/linux/nixos-rebuild/tests/default.nix
@@ -0,0 +1,14 @@
+{ pkgs, writers, nixos-rebuild }:
+
+let
+  writer = name: script:
+    writers.makePythonWriter pkgs.python310 pkgs.python3Packages name {
+      flakeIgnore = ["E201" "E202" "E231" "E302" "E305" "E501" "E999"];
+    } script;
+
+in
+  writers.writeDash "foo" ''
+    NIXOS_REBUILD_TEST_INSTRUMENTED=1 \
+      ${nixos-rebuild}/bin/nixos-rebuild dry-build 2>&1 \
+        | ${writer "nixos-rebuild-tests" ./nixos-rebuild-tests.py}
+  ''
diff --git a/pkgs/os-specific/linux/nixos-rebuild/tests/nixos-rebuild-tests.py b/pkgs/os-specific/linux/nixos-rebuild/tests/nixos-rebuild-tests.py
new file mode 100644
index 000000000000..95519e52fafe
--- /dev/null
+++ b/pkgs/os-specific/linux/nixos-rebuild/tests/nixos-rebuild-tests.py
@@ -0,0 +1,30 @@
+import json
+import sys
+import unittest
+
+def read_json_lines(f):
+    """read lines that are a json object"""
+    for line in f:
+        try:
+            yield json.loads(line)
+        except json.JSONDecodeError:
+            # ignore lines that are not json
+            pass
+
+class BasicTest(unittest.TestCase):
+    def test_basic(self):
+        tests = [
+            log_message_exact(self, "building the system configuration..."),
+            run_command_exact(self, ['nix-build', '<nixpkgs/nixos>', '-A', 'system', '-k', '--dry-run']),
+        ]
+        # this is a generator, so a second test won’t get anything atm
+        for (j, test) in zip(read_json_lines(sys.stdin), tests):
+            test(j)
+
+def run_command_exact(test, argv):
+    return lambda j: test.assertEqual({ "tag": "run_command", "argv": argv }, j)
+
+def log_message_exact(test, msg):
+    return lambda j: test.assertEqual({ "tag": "log", "argv": [msg]}, j)
+
+unittest.main()
