From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] nixos/test-driver: polish code a bit
Date: Wed, 02 Jun 2021 19:54:51 +0000
Message-ID: <125418.patch.2527a80d74d0@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/2527a80d74d0ad113cfe07c97c9b60a58061d83e
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py  | 89 +++++++++++++++++-----------
 nixos/lib/test-driver/lib/machine.py | 50 ++++++++--------
 nixos/lib/test-driver/test-driver.py |  8 +--
 nixos/lib/testing-python.nix         | 14 +++--
 4 files changed, 92 insertions(+), 69 deletions(-)

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index db70d41bb3c4..c013f056368b 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -1,5 +1,5 @@
 from contextlib import contextmanager
-from typing import Iterator, Optional
+from typing import Iterator, Optional, Callable
 import atexit
 import os
 import ptpython.repl
@@ -8,23 +8,28 @@ import subprocess
 import tempfile
 
 from pathlib import Path
+from pprint import pprint
 
 from machine import Machine, NixStartScript
 
 
 class VLan ():
-    def __init__(self, nr: int, tmp_dir: Path):
+    def __init__(self, nr: int, tmp_dir: Path, log: Callable):
         self.nr = nr
         self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
+        self.log = lambda msg: log(
+            f"[VLAN NR {self.nr}] {msg}", {"vde": self.nr})
 
         self.process: Optional[subprocess.Popen] = None
         self.pid: Optional[int] = None
         self.fd: Optional[os.file] = None
 
         # TODO: don't side-effect environment here
-        os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = self.socket_dir
+        os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = str(self.socket_dir)
 
     def start(self):
+
+        self.log("start")
         pty_master, pty_slave = pty.openpty()
 
         self.process = subprocess.Popen(
@@ -45,9 +50,16 @@ class VLan ():
         if not (self.socket_dir / "ctl").exists():
             raise Exception("cannot start vde_switch")
 
+        self.log(f"running (pid {self.pid})")
+
     def release(self):
-        self.fd.close()
-        self.process.terminate()
+        if self.pid is None:
+            return
+        self.log(f"kill me (pid {self.pid})")
+        if self.fd is not None:
+            self.fd.close()
+        if self.process is not None:
+            self.process.terminate()
 
 
 class Driver():
@@ -71,8 +83,7 @@ class Driver():
         tmp_dir.mkdir(mode=0o700, exist_ok=True)
 
         self.vlans = [
-            self.log(f"starting VDE switch for network {nr}") and
-            vlan_class(nr, tmp_dir) for nr in
+            vlan_class(nr, tmp_dir, logger.log_machinestate) for nr in
             list(dict.fromkeys(os.environ.get("VLANS", "").split()))
         ]
 
@@ -81,7 +92,6 @@ class Driver():
                 yield NixStartScript(s)
 
         self.machines = [
-            self.log(f"creating VM '{cmd.machine_name}'") and
             machine_class(
                 start_command=cmd,
                 keep_vm_state=keep_vm_state,
@@ -94,14 +104,11 @@ class Driver():
 
         @atexit.register
         def clean_up() -> None:
-            with self.log.nested("cleaning up"):
+            with self.log.nested("clean up"):
                 for machine in self.machines:
-                    if not machine.release():
-                        continue
-                    self.log(f"killed {machine.name} (pid {machine.pid})")
+                    machine.release()
                 for vlan in self.vlans:
                     vlan.release()
-                    self.log(f"killed {vlan.nr} (pid {vlan.pid})")
             self.log.release()
 
     @contextmanager
@@ -116,28 +123,42 @@ class Driver():
                 self.log(f'Test "{name}" failed with error:')
                 raise
 
-    def export_symbols(self):
-        global machines
-        machines = self.machines
-        machine_eval = [
-            "global {0}; {0} = machines[{1}]".format(m.name, idx) for idx, m in enumerate(machines)
-        ]
-
-        exec("\n".join(machine_eval))
-
-        global start_all, test_script
-        start_all = self.start_all
-        test_script = self.test_script
-
-        global subtest
+    def test_symbols(self):
 
         def subtest(name):
             self.subtest(name)
 
+        general_symbols = dict(
+            pprint=pprint,
+            os=os,
+            driver=self,
+            logger=self.log,
+            vlans=self.vlans,
+            machines=self.machines,
+            start_all=self.start_all,
+            test_script=self.test_script,
+            subtest=subtest,
+        )
+        machine_symbols = {
+            m.name: self.machines[idx] for idx, m in enumerate(self.machines)
+        }
+        vlan_symbols = {
+            f"vlan{v.nr}": self.vlans[idx] for idx, v in enumerate(self.vlans)
+        }
+        print(
+            "Available Symbols:\n    "
+            + ", ".join(map(lambda m: m.name, self.machines))
+            + "  -  "
+            + ", ".join(map(lambda v: f"vlan{v.nr}", self.vlans))
+            + "\n    -------\n    "
+            + ", ".join(list(general_symbols.keys()))
+        )
+        return {**general_symbols, **machine_symbols, **vlan_symbols}
+
     def test_script(self) -> None:
         """Run the test script from the environment ('testScript')
         """
-        with self.log.nested("running the VM test script"):
+        with self.log.nested("run the VM test script"):
             exec(os.environ["testScript"])
 
     def run_tests(self) -> None:
@@ -146,11 +167,11 @@ class Driver():
         """
         tests = os.environ.get("tests")
         if tests is not None:
-            with self.log.nested("running the VM test script"):
-                exec(tests, globals())
+            with self.log.nested("run the VM test script"):
+                exec(tests, self.test_symbols())
         else:
             ptpython.repl.embed(
-                locals(), globals(),
+                self.test_symbols(), {},
                 configure=self.configure_python_repl)
 
         # TODO: Collect coverage data
@@ -162,16 +183,16 @@ class Driver():
     def start_all(self) -> None:
         """Start all machines
         """
-        with self.log.nested("starting all VLans"):
+        with self.log.nested("start all VLans"):
             for vlan in self.vlans:
                 vlan.start()
-        with self.log.nested("starting all VMs"):
+        with self.log.nested("start all VMs"):
             for machine in self.machines:
                 machine.start()
 
     def join_all(self) -> None:
         """Wait for all machines to shut down
         """
-        with self.log.nested("waiting for all VMs to finish"):
+        with self.log.nested("wait for all VMs to finish"):
             for machine in self.machines:
                 machine.wait_for_shutdown()
diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
index 130b6737c47a..265bb9d8f8b6 100644
--- a/nixos/lib/test-driver/lib/machine.py
+++ b/nixos/lib/test-driver/lib/machine.py
@@ -172,6 +172,7 @@ class BaseStartCommand:
             f"{tty_opts}{display_opts}"
         )
 
+    @staticmethod
     def build_environment(
         state_dir: Path,
         shared_dir: Path,
@@ -269,9 +270,8 @@ class Machine:
         self.shell_path = self.state_dir / "shell"
         if (not self.keep_vm_state) and self.state_dir.exists():
             shutil.rmtree(self.state_dir)
-            self.log_machinestate(
-               f"deleting VM state directory {self.state_dir}\n"
-               "if you want to keep the VM state, pass --keep-vm-state"
+            log_machinestate(  # trick: shouldn't be a machine specific log
+               f"    -> delete state @ {self.state_dir}"
             )
         self.state_dir.mkdir(mode=0o700, exist_ok=True)
 
@@ -302,7 +302,7 @@ class Machine:
         if not self.booted:
             return
 
-        with self.nested("waiting for the VM to power off"):
+        with self.nested("wait for the VM to power off"):
             sys.stdout.flush()
             self.process.wait()
 
@@ -316,7 +316,7 @@ class Machine:
         if self.booted:
             return
 
-        self.log_machinestate("starting vm")
+        self.log_machinestate("start")
 
         def clear(path: Path) -> Path:
             if path.exists():
@@ -325,7 +325,7 @@ class Machine:
 
         def create_socket(path: Path) -> socket.socket:
             s = socket.socket(family=socket.AF_UNIX, type=socket.SOCK_STREAM)
-            s.bind(path)
+            s.bind(str(path))
             s.listen(1)
             return s
 
@@ -359,9 +359,9 @@ class Machine:
         """Kill this machine
         """
         if self.pid is None:
-            return False
+            return
+        self.log_machinestate(f"kill me (pid {self.pid})")
         self.process.kill()
-        return True
 
     def connect(self) -> None:
         """Connect to this machine's root shell
@@ -369,17 +369,15 @@ class Machine:
         if self.connected:
             return
 
-        with self.nested("waiting for the VM to finish booting"):
+        with self.nested("wait for the VM to finish booting"):
             self.start()
 
+            self.log_machinestate("connect to guest root shell")
             tic = time.time()
             self.shell.recv(1024)
             # TODO: Timeout
             toc = time.time()
-
-            self.log_machinestate("connected to guest root shell")
-            diff = toc - tic
-            self.log_machinestate(f"(connecting took {diff:.2f} seconds)")
+            self.log_machinestate(f"(took {(toc - tic):.2f} seconds)")
             self.connected = True
 
     def shutdown(self) -> None:
@@ -460,7 +458,7 @@ class Machine:
         """
         status, lines = self.systemctl(f'--no-pager show "{unit}"', user)
         if status != 0:
-            user_str = "" if user is None else f'under user "{user}"' 
+            user_str = "" if user is None else f'under user "{user}"'
             raise Exception(
                 f'retrieving systemctl info for unit "{unit}" {user_str}'
                 f"failed with exit code {status}"
@@ -498,7 +496,7 @@ class Machine:
         """Wether a unit has reached a specified state ("active" by default)
         """
         with self.nested(
-            f"checking if unit ‘{unit}’ has reached state '{require_state}'"
+            f"check if unit ‘{unit}’ has reached state '{require_state}'"
         ):
             info = self.get_unit_info(unit)
             state = info["ActiveState"]
@@ -575,7 +573,7 @@ class Machine:
             status, output = self.execute(command)
             return status == 0
 
-        with self.nested(f"waiting for success: {command}"):
+        with self.nested(f"wait for success: {command}"):
             retry(check_success)
         return output
 
@@ -590,7 +588,7 @@ class Machine:
             status, output = self.execute(command)
             return status != 0
 
-        with self.nested(f"waiting for failure: {command}"):
+        with self.nested(f"wait for failure: {command}"):
             retry(check_failure)
         return output
 
@@ -618,13 +616,13 @@ class Machine:
                 )
             return len(matcher.findall(text)) > 0
 
-        with self.nested(f"waiting for {regexp} to appear on tty {tty}"):
+        with self.nested(f"wait for {regexp} to appear on tty {tty}"):
             retry(tty_matches)
 
     def send_chars(self, chars: List[str]) -> None:
         """Send characters to this machine
         """
-        with self.nested(f"sending keys ‘{chars}‘"):
+        with self.nested(f"send keys ‘{chars}‘"):
             for char in chars:
                 self.send_key(char)
 
@@ -635,7 +633,7 @@ class Machine:
             status, _ = self.execute(f"test -e {filename}")
             return status == 0
 
-        with self.nested(f"waiting for file ‘{filename}‘"):
+        with self.nested(f"wait for file ‘{filename}‘"):
             retry(check_file)
 
     def wait_for_open_port(self, port: int) -> None:
@@ -644,7 +642,7 @@ class Machine:
             status, _ = self.execute(f"nc -z localhost {port}")
             return status == 0
 
-        with self.nested(f"waiting for TCP port {port}"):
+        with self.nested(f"wait for TCP port {port}"):
             retry(port_is_open)
 
     def wait_for_closed_port(self, port: int) -> None:
@@ -682,7 +680,7 @@ class Machine:
         tmp = Path(f"{filename}.ppm")
 
         with self.nested(
-            f"making screenshot {filename}",
+            f"make screenshot {filename}",
             {"image": filename.name},
         ):
             self.send_monitor_command(f"screendump {tmp}")
@@ -777,14 +775,14 @@ class Machine:
 
             return False
 
-        with self.nested(f"waiting for {regex} to appear on screen"):
+        with self.nested(f"wait for {regex} to appear on screen"):
             retry(screen_matches)
 
     def wait_for_console_text(self, regex: str) -> None:
         """Waits until regex matches this machine's console output.
         Can match multiple lines.
         """
-        self.log_machinestate(f"waiting for {regex} to appear on console")
+        self.log_machinestate(f"wait for {regex} to appear on console")
         # Buffer the console output, this is needed
         # to match multiline regexes.
         console = io.StringIO()
@@ -822,7 +820,7 @@ class Machine:
             status, _ = self.execute("[ -e /tmp/.X11-unix/X0 ]")
             return status == 0
 
-        with self.nested("waiting for the X11 server"):
+        with self.nested("wait for the X11 server"):
             retry(check_x)
 
     def get_window_names(self) -> List[str]:
@@ -853,7 +851,7 @@ class Machine:
                 )
             return any(pattern.search(name) for name in names)
 
-        with self.nested("Waiting for a window to appear"):
+        with self.nested("Wait for a window to appear"):
             retry(window_is_visible)
 
     def sleep(self, secs: int) -> None:
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 2e8b3403fc02..6b6df12c0289 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -1,11 +1,9 @@
 #! /somewhere/python3
 import argparse
 import time
-
 from logger import Logger
 from driver import Driver
 
-
 if __name__ == "__main__":
     arg_parser = argparse.ArgumentParser()
     arg_parser.add_argument(
@@ -17,11 +15,11 @@ if __name__ == "__main__":
     (cli_args, vm_scripts) = arg_parser.parse_known_args()
 
     logger = Logger()
-
+    if not cli_args.keep_vm_state:
+        logger("Machine state will be reset. To keep it, pass --keep-vm-state")
     driver = Driver(logger, vm_scripts, cli_args.keep_vm_state)
-    driver.export_symbols()
 
     tic = time.time()
     driver.run_tests()
     toc = time.time()
-    print("test script finished in {:.2f}s".format(toc - tic))
+    print(f"test script finished in {(toc-tic):.2f}s")
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index f360b9443e1c..c3985348b412 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -34,15 +34,21 @@ rec {
       preferLocalBuild = true;
 
       buildPhase = ''
+        PYTHONPATH="${testDriverLib}:$PYTHONPATH"
         python <<EOF
         from pydoc import importfile
-        with open('driver-exports', 'w') as fp:
-          fp.write(','.join(dir(importfile('${testDriverScript}'))))
+        with open('driver-symbols', 'w') as fp:
+          t = importfile("${testDriverScript}")
+          logger = t.Logger()
+          driver = t.Driver(logger, [])
+          test_symbols = list(driver.test_symbols().keys())
+          fp.write(','.join(test_symbols))
         EOF
       '';
 
       doCheck = true;
       checkPhase = ''
+        PYTHONPATH="${testDriverLib}:$PYTHONPATH"
         mypy --disallow-untyped-defs \
              --no-implicit-optional \
              --ignore-missing-imports ${testDriverScript}
@@ -61,7 +67,7 @@ rec {
             --prefix PYTHONPATH : ${testDriverLib} \
             --prefix PATH : "${lib.makeBinPath [ qemu_pkg vde2 netpbm coreutils ]}" \
 
-          install -m 0644 -vD driver-exports $out/nix-support/driver-exports
+          install -m 0644 -vD driver-symbols $out/nix-support/driver-symbols
         '';
     };
 
@@ -181,7 +187,7 @@ rec {
             ${lib.optionalString (!skipLint) ''
               PYFLAKES_BUILTINS="$(
                 echo -n ${lib.escapeShellArg (lib.concatStringsSep "," nodeHostNames)},
-                < ${lib.escapeShellArg "${testDriver}/nix-support/driver-exports"}
+                < ${lib.escapeShellArg "${testDriver}/nix-support/driver-symbols"}
               )" ${python3Packages.pyflakes}/bin/pyflakes $out/test-script
             ''}
 
