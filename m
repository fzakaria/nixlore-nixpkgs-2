From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] nixos/tests/test-driver: retrieve driver config in a single place
Date: Wed, 02 Jun 2021 19:54:57 +0000
Message-ID: <125418.patch.5804194ce725@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/5804194ce725f2b3c0e91554c763530a1b429d57
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py  | 23 ++++++++++++++++++-----
 nixos/lib/test-driver/test-driver.py | 10 +++++++++-
 2 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index 5c1e23d5898f..370004bff24d 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -21,10 +21,23 @@ from logger import Logger
 
 
 class Driver:
+    """A handle to the driver that sets up the environment
+    and runs the tests"""
+    logger: Logger
+    vm_scripts: List[str]
+    tests: str
+    interactive: bool = False
+    keep_vm_state: bool = False
+    configure_python_repl: Callable = id
+    machine_class: Type[Machine] = Machine
+    vlan_class: Type[VLan] = VLan
+
     def __init__(
         self,
         logger: Logger,
         vm_scripts: List[str],
+        tests: str,
+        interactive: bool = False,
         keep_vm_state: bool = False,
         configure_python_repl: Callable = id,
         machine_class: Type[Machine] = Machine,
@@ -36,6 +49,8 @@ class Driver:
         """
         self.log = logger
         self.configure_python_repl = configure_python_repl
+        self.tests = tests
+        self.interactive = interactive
 
         tmp_dir = Path(os.environ.get("TMPDIR", tempfile.gettempdir()))
         tmp_dir.mkdir(mode=0o700, exist_ok=True)
@@ -115,16 +130,14 @@ class Driver:
     def test_script(self) -> None:
         """Run the test script from the environment ('testScript')"""
         with self.log.nested("run the VM test script"):
-            exec(os.environ["testScript"])
+            exec(self.tests, self.test_symbols())
 
     def run_tests(self) -> None:
         """Run all tests from the environment ('test')
         or drop into a python repl for interactive execution
         """
-        tests = os.environ.get("tests")
-        if tests is not None:
-            with self.log.nested("run the VM test script"):
-                exec(tests, self.test_symbols())
+        if not self.interactive:
+            self.test_script()
         else:
             ptpython.repl.embed(
                 self.test_symbols(), {}, configure=self.configure_python_repl
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 05e21176f5ac..dec6cc7b947c 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -1,6 +1,8 @@
 #! /somewhere/python3
 import argparse
 import time
+import os
+
 from logger import Logger
 from driver import Driver
 
@@ -16,10 +18,16 @@ if __name__ == "__main__":
     # machines. They are passed as cli args after
     (cli_args, rest) = arg_parser.parse_known_args()
 
+    interactive = False
+    interactive_tests = os.environ.get("testScript")
+    tests = os.environ.get("tests", interactive_tests)
+    if interactive_tests is not None:
+        interactive = True
+
     logger = Logger()
     if not cli_args.keep_vm_state:
         logger("Machine state will be reset. To keep it, pass --keep-vm-state")
-    driver = Driver(logger, rest, cli_args.keep_vm_state)
+    driver = Driver(logger, rest, tests, interactive, cli_args.keep_vm_state)
 
     tic = time.time()
     driver.run_tests()
