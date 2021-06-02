From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] nixos/test-driver: fix black style checking
Date: Wed, 02 Jun 2021 19:54:54 +0000
Message-ID: <125418.patch.4fb56ea0b03e@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/4fb56ea0b03e94dee5f6ffeded5309baacd158f9
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py  |  33 ++++-----
 nixos/lib/test-driver/lib/logger.py  |   3 +-
 nixos/lib/test-driver/lib/machine.py | 106 +++++++++++----------------
 3 files changed, 60 insertions(+), 82 deletions(-)

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index 6e78b293fe87..3555cec12ef9 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -12,11 +12,12 @@ from pathlib import Path
 from pprint import pprint
 
 from machine import Machine, NixStartScript
+
 # for typing
 from logger import Logger
 
 
-class VLan ():
+class VLan:
     nr: int
     socket_dir: Path
     log: Callable
@@ -29,8 +30,8 @@ class VLan ():
         self.nr = nr
         self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
         # setattr workaround for mypy type checking, see: https://git.io/JGyNT
-        setattr(self, "log", lambda msg: log(
-            f"[VLAN NR {self.nr}] {msg}", {"vde": self.nr})
+        setattr(
+            self, "log", lambda msg: log(f"[VLAN NR {self.nr}] {msg}", {"vde": self.nr})
         )
 
         # TODO: don't side-effect environment here
@@ -71,7 +72,7 @@ class VLan ():
             self.process.terminate()
 
 
-class Driver():
+class Driver:
     def __init__(
         self,
         logger: Logger,
@@ -92,8 +93,8 @@ class Driver():
         tmp_dir.mkdir(mode=0o700, exist_ok=True)
 
         self.vlans = [
-            vlan_class(int(nr), tmp_dir, logger.log_machinestate) for nr in
-            list(dict.fromkeys(os.environ.get("VLANS", "").split()))
+            vlan_class(int(nr), tmp_dir, logger.log_machinestate)
+            for nr in list(dict.fromkeys(os.environ.get("VLANS", "").split()))
         ]
 
         def cmd(scripts: List[str]) -> Iterator[NixStartScript]:
@@ -108,7 +109,8 @@ class Driver():
                 log_serial=logger.log_serial,
                 log_machinestate=logger.log_machinestate,
                 tmp_dir=tmp_dir,
-            ) for cmd in cmd(vm_scripts)
+            )
+            for cmd in cmd(vm_scripts)
         ]
 
         @atexit.register
@@ -121,8 +123,7 @@ class Driver():
             self.log.release()
 
     def subtest(self, name: str) -> Iterator[None]:
-        """Group logs under a given test name
-        """
+        """Group logs under a given test name"""
         with self.log.nested(name):
             try:
                 yield
@@ -132,7 +133,6 @@ class Driver():
                 raise
 
     def test_symbols(self) -> Dict[str, Any]:
-
         @contextmanager
         def subtest(name: str) -> Iterator[None]:
             return self.subtest(name)
@@ -165,8 +165,7 @@ class Driver():
         return {**general_symbols, **machine_symbols, **vlan_symbols}
 
     def test_script(self) -> None:
-        """Run the test script from the environment ('testScript')
-        """
+        """Run the test script from the environment ('testScript')"""
         with self.log.nested("run the VM test script"):
             exec(os.environ["testScript"])
 
@@ -180,8 +179,8 @@ class Driver():
                 exec(tests, self.test_symbols())
         else:
             ptpython.repl.embed(
-                self.test_symbols(), {},
-                configure=self.configure_python_repl)
+                self.test_symbols(), {}, configure=self.configure_python_repl
+            )
 
         # TODO: Collect coverage data
 
@@ -190,8 +189,7 @@ class Driver():
                 machine.execute("sync")
 
     def start_all(self) -> None:
-        """Start all machines
-        """
+        """Start all machines"""
         with self.log.nested("start all VLans"):
             for vlan in self.vlans:
                 vlan.start()
@@ -200,8 +198,7 @@ class Driver():
                 machine.start()
 
     def join_all(self) -> None:
-        """Wait for all machines to shut down
-        """
+        """Wait for all machines to shut down"""
         with self.log.nested("wait for all VMs to finish"):
             for machine in self.machines:
                 machine._wait_for_shutdown()
diff --git a/nixos/lib/test-driver/lib/logger.py b/nixos/lib/test-driver/lib/logger.py
index 86ebf8d374cf..ce1a4fbf10cf 100644
--- a/nixos/lib/test-driver/lib/logger.py
+++ b/nixos/lib/test-driver/lib/logger.py
@@ -43,8 +43,7 @@ class XmlLogger(Logger):
 
         self.logfile = os.environ.get("LOGFILE")
         if self.logfile is None:
-            raise Exception(
-                "Using XmlLogger, but LOGFILE env variable not defined")
+            raise Exception("Using XmlLogger, but LOGFILE env variable not defined")
         self.logfile_handle = codecs.open(self.logfile, "wb")
         self.xml = XMLGenerator(self.logfile_handle, encoding="utf-8")
         self.queue: "Queue[Tuple[str,Dict[str, str]]]" = Queue()
diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
index 7d7f8d385d0f..a50313bbc6d2 100644
--- a/nixos/lib/test-driver/lib/machine.py
+++ b/nixos/lib/test-driver/lib/machine.py
@@ -1,8 +1,6 @@
 from contextlib import contextmanager
 from queue import Queue
-from typing import (
-    Tuple, Any, Callable, Dict, Optional, List, Iterable, Iterator
-)
+from typing import Tuple, Any, Callable, Dict, Optional, List, Iterable, Iterator
 import queue
 import io
 import _thread
@@ -150,15 +148,16 @@ class BaseStartCommand:
                 " -device virtconsole,chardev=console"
             )
         display_opts = ""
-        display_available = any(
-            x in os.environ for x in ["DISPLAY", "WAYLAND_DISPLAY"])
+        display_available = any(x in os.environ for x in ["DISPLAY", "WAYLAND_DISPLAY"])
         if display_available:
             display_opts += " -nographic"
 
         # qemu options
         qemu_opts = ""
         qemu_opts += (
-            "" if allow_reboot else " -no-reboot"
+            ""
+            if allow_reboot
+            else " -no-reboot"
             " -device virtio-serial"
             " -device virtconsole,chardev=shell"
             " -serial stdio"
@@ -226,8 +225,8 @@ class NixStartScript(BaseStartCommand):
 
 
 class Machine:
-    """A handle to the machine with this name
-    """
+    """A handle to the machine with this name"""
+
     name: str
     log_serial: Callable
     log_machinestate: Callable
@@ -264,11 +263,15 @@ class Machine:
         allow_reboot: bool = False,
     ) -> None:
         # setattr workaround for mypy type checking, see: https://git.io/JGyNT
-        setattr(self, "log_serial", lambda msg: log_serial(
-            f"[{name} LOG] {msg}", {"machine": name})
+        setattr(
+            self,
+            "log_serial",
+            lambda msg: log_serial(f"[{name} LOG] {msg}", {"machine": name}),
         )
-        setattr(self, "log_machinestate", lambda msg: log_machinestate(
-            f"[{name} MCS] {msg}", {"machine": name})
+        setattr(
+            self,
+            "log_machinestate",
+            lambda msg: log_machinestate(f"[{name} MCS] {msg}", {"machine": name}),
         )
         self.tmp_dir = tmp_dir
         self.keep_vm_state = keep_vm_state
@@ -290,7 +293,7 @@ class Machine:
         setattr(self, "nested", (callable(nest_op) and nest_op or dummy_nest))
 
         # set up directories
-        self.shared_dir = (self.tmp_dir / "shared-xchg")
+        self.shared_dir = self.tmp_dir / "shared-xchg"
         self.shared_dir.mkdir(mode=0o700, exist_ok=True)
 
         self.state_dir = self.tmp_dir / f"vm-state-{self.name}"
@@ -299,7 +302,7 @@ class Machine:
         if (not self.keep_vm_state) and self.state_dir.exists():
             shutil.rmtree(self.state_dir)
             log_machinestate(  # trick: shouldn't be a machine specific log
-               f"    -> delete state @ {self.state_dir}"
+                f"    -> delete state @ {self.state_dir}"
             )
         self.state_dir.mkdir(mode=0o700, exist_ok=True)
 
@@ -329,8 +332,7 @@ class Machine:
             self.connected = False
 
     def start(self) -> None:
-        """Start this machine
-        """
+        """Start this machine"""
         if self.booted:
             return
 
@@ -350,8 +352,10 @@ class Machine:
         monitor_socket = create_socket(clear(self.monitor_path))
         shell_socket = create_socket(clear(self.shell_path))
         self.process = self.start_command.run(
-            self.state_dir, self.shared_dir,
-            self.monitor_path, self.shell_path,
+            self.state_dir,
+            self.shared_dir,
+            self.monitor_path,
+            self.shell_path,
         )
         self.monitor, _ = monitor_socket.accept()
         self.shell, _ = shell_socket.accept()
@@ -375,8 +379,7 @@ class Machine:
         self.log_machinestate(f"QEMU running (pid {self.pid})")
 
     def release(self) -> None:
-        """Kill this machine
-        """
+        """Kill this machine"""
         if self.pid is None:
             return
         assert self.process
@@ -384,8 +387,7 @@ class Machine:
         self.process.kill()
 
     def connect(self) -> None:
-        """Connect to this machine's root shell
-        """
+        """Connect to this machine's root shell"""
         if self.connected:
             return
 
@@ -402,8 +404,7 @@ class Machine:
             self.connected = True
 
     def shutdown(self) -> None:
-        """Shut down this machine
-        """
+        """Shut down this machine"""
         if not self.booted:
             return
 
@@ -413,8 +414,7 @@ class Machine:
         self._wait_for_shutdown()
 
     def crash(self) -> None:
-        """Simulate to crash this machine
-        """
+        """Simulate to crash this machine"""
         if not self.booted:
             return
 
@@ -430,18 +430,15 @@ class Machine:
         self.send_monitor_command("set_link virtio-net-pci.1 off")
 
     def unblock(self) -> None:
-        """Make this machine reachable.
-        """
+        """Make this machine reachable."""
         self.send_monitor_command("set_link virtio-net-pci.1 on")
 
     def is_up(self) -> bool:
-        """Wether this machine is booted and it's root shell is connected
-        """
+        """Wether this machine is booted and it's root shell is connected"""
         return self.booted and self.connected
 
     def send_monitor_command(self, command: str) -> str:
-        """Send a low level monitor command to this machine
-        """
+        """Send a low level monitor command to this machine"""
         message = (f"{command}\n").encode()
         self.log_machinestate("send monitor command: {command}")
         assert self.monitor
@@ -515,11 +512,8 @@ class Machine:
         return self.execute(f"systemctl {q}")
 
     def require_unit_state(self, unit: str, require_state: str = "active") -> None:
-        """Wether a unit has reached a specified state ("active" by default)
-        """
-        with self.nested(
-            f"check if unit ‘{unit}’ has reached state '{require_state}'"
-        ):
+        """Wether a unit has reached a specified state ("active" by default)"""
+        with self.nested(f"check if unit ‘{unit}’ has reached state '{require_state}'"):
             info = self.get_unit_info(unit)
             state = info["ActiveState"]
             if state != require_state:
@@ -529,8 +523,7 @@ class Machine:
                 )
 
     def execute(self, command: str) -> Tuple[int, str]:
-        """Execute a shell command on this machine.
-        """
+        """Execute a shell command on this machine."""
         self.connect()
 
         assert self.shell
@@ -566,9 +559,7 @@ class Machine:
                 status, out = self.execute(command)
                 if status != 0:
                     self.log_machinestate(f"output: {out}")
-                    raise Exception(
-                        f"command `{command}` failed (exit code {status})"
-                    )
+                    raise Exception(f"command `{command}` failed (exit code {status})")
                 output += out
         return output
 
@@ -579,9 +570,7 @@ class Machine:
             with self.nested(f"must fail: {command}"):
                 (status, out) = self.execute(command)
                 if status == 0:
-                    raise Exception(
-                        f"command `{command}` unexpectedly succeeded"
-                    )
+                    raise Exception(f"command `{command}` unexpectedly succeeded")
                 output += out
         return output
 
@@ -616,8 +605,7 @@ class Machine:
         return output
 
     def get_tty_text(self, tty: str) -> str:
-        """Obtain text from a specified tty of this machine
-        """
+        """Obtain text from a specified tty of this machine"""
         status, output = self.execute(
             f"fold -w$(stty -F /dev/tty{tty} size | "
             f"awk '{{print $2}}') /dev/vcs{tty}"
@@ -646,8 +634,7 @@ class Machine:
             retry(tty_matches)
 
     def send_chars(self, chars: List[str]) -> None:
-        """Send characters to this machine
-        """
+        """Send characters to this machine"""
         with self.nested(f"send keys ‘{chars}‘"):
             for char in chars:
                 self.send_key(char)
@@ -664,6 +651,7 @@ class Machine:
 
     def wait_for_open_port(self, port: int) -> None:
         """Waits until the specified port is opened on this machine."""
+
         def port_is_open(_: Any) -> bool:
             status, _ = self.execute(f"nc -z localhost {port}")
             return status == 0
@@ -673,6 +661,7 @@ class Machine:
 
     def wait_for_closed_port(self, port: int) -> None:
         """Waits until the specified port is closed on this machine."""
+
         def port_is_closed(_: Any) -> bool:
             status, _ = self.execute(f"nc -z localhost {port}")
             return status != 0
@@ -680,18 +669,15 @@ class Machine:
         retry(port_is_closed)
 
     def start_job(self, jobname: str, user: Optional[str] = None) -> Tuple[int, str]:
-        """Starts a systemctl job on this machine
-        """
+        """Starts a systemctl job on this machine"""
         return self.systemctl(f"start {jobname}", user)
 
     def stop_job(self, jobname: str, user: Optional[str] = None) -> Tuple[int, str]:
-        """Stops a systemctl job on this machine
-        """
+        """Stops a systemctl job on this machine"""
         return self.systemctl(f"stop {jobname}", user)
 
     def wait_for_job(self, jobname: str) -> None:
-        """Alias as wait for units
-        """
+        """Alias as wait for units"""
         self.wait_for_unit(jobname)
 
     def screenshot(self, name: str) -> None:
@@ -775,8 +761,7 @@ class Machine:
                 shutil.copy(intermediate, abs_target)
 
     def dump_tty_contents(self, tty: str) -> None:
-        """Debugging: Dump the contents of the TTY<n>
-        """
+        """Debugging: Dump the contents of the TTY<n>"""
         self.execute(f"fold -w 80 /dev/vcs{tty} | systemd-cat")
 
     def _get_screen_text_variants(self, model_ids: Iterable[int]) -> List[str]:
@@ -886,8 +871,7 @@ class Machine:
             retry(window_is_visible)
 
     def sleep(self, secs: int) -> None:
-        """Sleep the machine for x nr of seconds
-        """
+        """Sleep the machine for x nr of seconds"""
         # We want to sleep in *guest* time, not *host* time.
         self.succeed(f"sleep {secs}")
 
@@ -895,6 +879,4 @@ class Machine:
         """Forward a TCP port on the host to a TCP port on the guest.
         Useful during interactive testing.
         """
-        self.send_monitor_command(
-            f"hostfwd_add tcp::{host_port}-:{guest_port}"
-        )
+        self.send_monitor_command(f"hostfwd_add tcp::{host_port}-:{guest_port}")
