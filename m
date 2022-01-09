From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nixos/test-driver: check expression parses before executing
Date: Sun, 09 Jan 2022 17:35:36 +0000
Message-ID: <154168.patch.03ab2f83d1e4@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/03ab2f83d1e4a4882ea0d1ba87dd63faeca58cf6
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix            | 3 ++-
 nixos/lib/test-driver/test_driver/machine.py | 7 ++++++-
 nixos/tests/nixos-test-driver/low_level.py   | 3 +++
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 3aee91343189..581baebe2ef8 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -17,7 +17,8 @@ python3Packages.buildPythonApplication rec {
   version = "1.1";
   src = ./.;
 
-  propagatedBuildInputs = [ coreutils netpbm python3Packages.colorama python3Packages.ptpython qemu_pkg socat vde2 ]
+  propagatedBuildInputs = [ coreutils netpbm socat vde2 qemu_pkg ]
+    ++ (with python3Packages; [ colorama ptpython bashlex ])
     ++ (lib.optionals enableOCR [ imagemagick_light tesseract4 ]);
 
   doCheck = true;
diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 40392276791b..1370a894a8d9 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -1,8 +1,9 @@
-from contextlib import _GeneratorContextManager
+from contextlib import _GeneratorContextManager, suppress
 from pathlib import Path
 from queue import Queue
 from typing import Any, Callable, Dict, Iterable, List, Optional, Tuple, Union
 import base64
+import bashlex
 import io
 import os
 import queue
@@ -483,6 +484,10 @@ class Machine:
         self.run_callbacks()
         self.connect()
 
+        with suppress(NotImplementedError):
+            # This should succeed, otherwise it will raise an exception:
+            bashlex.parse(command)
+
         if timeout is not None:
             command = f"timeout {timeout} sh -c {shlex.quote(command)}"
 
diff --git a/nixos/tests/nixos-test-driver/low_level.py b/nixos/tests/nixos-test-driver/low_level.py
index b2c19213d6aa..06c7c549309f 100644
--- a/nixos/tests/nixos-test-driver/low_level.py
+++ b/nixos/tests/nixos-test-driver/low_level.py
@@ -12,6 +12,9 @@ with subtest("low-level commands"):
         assert machine.execute("true") == (0, "")
         assert machine.execute("false", check_return=False) == (-1, "")
 
+        with must_raise("unexpected token"):
+            machine.execute(")")
+
     with subtest("succeed"):
         r = machine.succeed("echo hello")
         assert r == "hello\n"
