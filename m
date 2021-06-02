From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] nixos/test-driver: refactor vlans creation
Date: Wed, 02 Jun 2021 19:54:43 +0000
Message-ID: <125418.patch.7c1554cd5d65@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/7c1554cd5d659933639f9ee1fb4ddfacb98f1bba
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py  | 147 ++++++++++++++++-----------
 nixos/lib/test-driver/lib/machine.py |   8 ++
 nixos/lib/test-driver/test-driver.py |   3 +-
 3 files changed, 94 insertions(+), 64 deletions(-)

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index fecdeed28b0f..d8159f0ca544 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -1,10 +1,9 @@
 from contextlib import contextmanager
-from typing import Iterator
+from typing import Iterator, Optional
 import atexit
 import os
 import ptpython.repl
 import pty
-import re
 import subprocess
 import sys
 import tempfile
@@ -12,59 +11,99 @@ import traceback
 
 import common
 
-from machine import NixStartScript
+from machine import Machine, NixStartScript
 
 
-def test_script() -> None:
-    exec(os.environ["testScript"])
+class VLan ():
+    def __init__(self, nr: int, tmp_dir: str):
+        self.nr = nr
+        self.socket_dir = os.path.join(tmp_dir, f"vde{self.nr}.ctl")
+
+        self.process: Optional[subprocess.Popen] = None
+        self.pid: Optional[int] = None
+        self.fd: Optional[os.file] = None
+
+        # TODO: don't side-effect environment here
+        os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = self.socket_dir
+
+    def start(self):
+        pty_master, pty_slave = pty.openpty()
+
+        self.process = subprocess.Popen(
+            ["vde_switch", "-s", self.socket_dir, "--dirmode", "0700"],
+            stdin=pty_slave,
+            stdout=subprocess.PIPE,
+            stderr=subprocess.PIPE,
+            shell=False,
+        )
+        self.pid = self.process.pid
+        self.fd = os.fdopen(pty_master, "w")
+        self.fd.write("version\n")
+
+        # TODO: perl version checks if this can be read from
+        # an if not, dies. we could hang here forever. Fix it.
+        assert self.process.stdout is not None
+        self.process.stdout.readline()
+        if not os.path.exists(os.path.join(self.socket_dir, "ctl")):
+            raise Exception("cannot start vde_switch")
+
+    def release(self):
+        self.fd.close()
+        self.process.terminate()
 
 
 class Driver():
-    def __init__(self, machine_class, log, vm_scripts, keep_vm_state,
-                 configure_python_repl=id,
-                 machine_config_modifier=lambda x: x):
+    def __init__(
+        self,
+        logger,
+        vm_scripts,
+        keep_vm_state=False,
+        configure_python_repl=id,
+        machine_class=Machine,
+        vlan_class=VLan,
+    ):
         """
         Args:
-            - configure_python_repl: a function to configure the ptpython.repl
+            - configure_python_repl: a function to configure ptpython.repl
         """
-        self.log = log
-        self.machine_class = machine_class
-        self.vm_scripts = vm_scripts
+        self.log = logger
         self.configure_python_repl = configure_python_repl
 
         tmp_dir = os.environ.get("TMPDIR", tempfile.gettempdir())
         os.makedirs(tmp_dir, mode=0o700, exist_ok=True)
 
-        vlan_nrs = list(dict.fromkeys(os.environ.get("VLANS", "").split()))
-        vde_sockets = [self.create_vlan(v) for v in vlan_nrs]
-        for nr, vde_socket, _, _ in vde_sockets:
-            os.environ["QEMU_VDE_SOCKET_{}".format(nr)] = vde_socket
-
-        def create_machine(script):
-            name = "machine"
-            match = re.search("run-(.+)-vm$", script)
-            if match:
-                name = match.group(1)
-            args = {
-                "startCommand": NixStartScript(script),
-                "keepVmState": keep_vm_state,
-                "name": name,
-                "redirectSerial": os.environ.get("USE_SERIAL", "0") == "1",
-                "log_serial": log.log_serial,
-                "log_machinestate": log.log_machinestate,
-                "tmp_dir": tmp_dir,
-            }
-            return self.machine_class(machine_config_modifier(args))
-
-        self.machines = [create_machine(s) for s in self.vm_scripts]
+        self.vlans = [
+            self.log(f"starting VDE switch for network {nr}") and
+            vlan_class(nr, tmp_dir) for nr in
+            list(dict.fromkeys(os.environ.get("VLANS", "").split()))
+        ]
+
+        def cmd(scripts):
+            for s in scripts:
+                yield NixStartScript(s)
+
+        self.machines = [
+            self.log(f"creating VM '{cmd.machine_name}'") and
+            machine_class(
+                start_command=cmd,
+                keep_vm_state=keep_vm_state,
+                name=cmd.machine_name,
+                log_serial=logger.log_serial,
+                log_machinestate=logger.log_machinestate,
+                tmp_dir=tmp_dir,
+            ) for cmd in cmd(vm_scripts)
+        ]
 
         @atexit.register
         def clean_up() -> None:
             with self.log.nested("cleaning up"):
-                for machine in machines:
-                    machine.release()
-                for _, _, process, _ in vde_sockets:
-                    process.terminate()
+                for machine in self.machines:
+                    if not machine.release():
+                        continue
+                    self.log(f"killed {machine.name} (pid {machine.pid})")
+                for vlan in self.vlans:
+                    vlan.release()
+                    self.log(f"killed {vlan.nr} (pid {vlan.pid})")
             self.log.release()
 
     @contextmanager
@@ -90,12 +129,17 @@ class Driver():
 
         global start_all, test_script
         start_all = self.start_all
+        test_script = self.test_script
 
         global subtest
 
         def subtest(name):
             self.subtest(name)
 
+    def test_script(self) -> None:
+        with self.log.nested("running the VM test script"):
+            exec(os.environ["testScript"])
+
     def run_tests(self) -> None:
         tests = os.environ.get("tests", None)
         if tests is not None:
@@ -118,6 +162,9 @@ class Driver():
                 machine.execute("sync")
 
     def start_all(self) -> None:
+        with self.log.nested("starting all VLans"):
+            for vlan in self.vlans:
+                vlan.start()
         with self.log.nested("starting all VMs"):
             for machine in self.machines:
                 machine.start()
@@ -126,27 +173,3 @@ class Driver():
         with self.log.nested("waiting for all VMs to finish"):
             for machine in self.machines:
                 machine.wait_for_shutdown()
-
-    def create_vlan(self, vlan_nr: str) -> Tuple[str, str, "subprocess.Popen[bytes]", Any]:
-        self.log.log("starting VDE switch for network {}".format(vlan_nr))
-        vde_socket = tempfile.mkdtemp(
-            prefix="nixos-test-vde-", suffix="-vde{}.ctl".format(vlan_nr)
-        )
-        pty_master, pty_slave = pty.openpty()
-        vde_process = subprocess.Popen(
-            ["vde_switch", "-s", vde_socket, "--dirmode", "0700"],
-            stdin=pty_slave,
-            stdout=subprocess.PIPE,
-            stderr=subprocess.PIPE,
-            shell=False,
-        )
-        fd = os.fdopen(pty_master, "w")
-        fd.write("version\n")
-        # TODO: perl version checks if this can be read from
-        # an if not, dies. we could hang here forever. Fix it.
-        assert vde_process.stdout is not None
-        vde_process.stdout.readline()
-        if not os.path.exists(os.path.join(vde_socket, "ctl")):
-            raise Exception("cannot start vde_switch")
-
-        return (vlan_nr, vde_socket, vde_process, fd)
diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
index d11e819d20ba..2bae0256b720 100644
--- a/nixos/lib/test-driver/lib/machine.py
+++ b/nixos/lib/test-driver/lib/machine.py
@@ -211,6 +211,14 @@ class NixStartScript(BaseStartCommand):
     def __init__(self, script: str):
         self._cmd = script
 
+    @property
+    def machine_name():
+        match = re.search("run-(.+)-vm$", self._cmd)
+        name = "machine"
+        if match:
+            name = match.group(1)
+        return name
+
 
 class StartCommand(BaseStartCommand):
     """ unused, legacy?
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 333a823b0287..2e8b3403fc02 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -2,7 +2,6 @@
 import argparse
 import time
 
-from machine import Machine
 from logger import Logger
 from driver import Driver
 
@@ -19,7 +18,7 @@ if __name__ == "__main__":
 
     logger = Logger()
 
-    driver = Driver(Machine, logger, vm_scripts, cli_args.keep_vm_state)
+    driver = Driver(logger, vm_scripts, cli_args.keep_vm_state)
     driver.export_symbols()
 
     tic = time.time()
