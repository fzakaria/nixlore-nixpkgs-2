From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] nixos/tests/test-driver: add some clarifying docstrings & comments
Date: Wed, 02 Jun 2021 19:54:56 +0000
Message-ID: <125418.patch.d12002eb1539@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/d12002eb1539f2ab65c2ee4134c833702d117717
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py       |  68 ++-----------
 nixos/lib/test-driver/lib/logger.py       |  15 ++-
 nixos/lib/test-driver/lib/machine.py      | 107 +++------------------
 nixos/lib/test-driver/lib/startcommand.py | 112 ++++++++++++++++++++++
 nixos/lib/test-driver/lib/vlan.py         |  73 ++++++++++++++
 nixos/lib/test-driver/test-driver.py      |   6 +-
 6 files changed, 215 insertions(+), 166 deletions(-)
 create mode 100644 nixos/lib/test-driver/lib/startcommand.py
 create mode 100644 nixos/lib/test-driver/lib/vlan.py

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index 3555cec12ef9..5c1e23d5898f 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -1,77 +1,25 @@
+"""The Driver knows how to initialize the test environment
+and start the tests.
+"""
+
 from contextlib import contextmanager
-from typing import Iterator, Optional, Callable, List, Dict, Any, Type
+from typing import Iterator, Callable, List, Dict, Any, Type
 import atexit
 import os
-import io
 import ptpython.repl
-import pty
-import subprocess
 import tempfile
 
 from pathlib import Path
 from pprint import pprint
 
-from machine import Machine, NixStartScript
+from vlan import VLan
+from startcommand import NixStartScript
+from machine import Machine
 
 # for typing
 from logger import Logger
 
 
-class VLan:
-    nr: int
-    socket_dir: Path
-    log: Callable
-
-    process: Optional[subprocess.Popen]
-    pid: Optional[int]
-    fd: Optional[io.TextIOBase]
-
-    def __init__(self, nr: int, tmp_dir: Path, log: Callable):
-        self.nr = nr
-        self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
-        # setattr workaround for mypy type checking, see: https://git.io/JGyNT
-        setattr(
-            self, "log", lambda msg: log(f"[VLAN NR {self.nr}] {msg}", {"vde": self.nr})
-        )
-
-        # TODO: don't side-effect environment here
-        os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = str(self.socket_dir)
-
-    def start(self) -> None:
-
-        self.log("start")
-        pty_master, pty_slave = pty.openpty()
-
-        self.process = subprocess.Popen(
-            ["vde_switch", "-s", self.socket_dir, "--dirmode", "0700"],
-            stdin=pty_slave,
-            stdout=subprocess.PIPE,
-            stderr=subprocess.PIPE,
-            shell=False,
-        )
-        self.pid = self.process.pid
-        self.fd = os.fdopen(pty_master, "w")
-        self.fd.write("version\n")
-
-        # TODO: perl version checks if this can be read from
-        # an if not, dies. we could hang here forever. Fix it.
-        assert self.process.stdout is not None
-        self.process.stdout.readline()
-        if not (self.socket_dir / "ctl").exists():
-            raise Exception("cannot start vde_switch")
-
-        self.log(f"running (pid {self.pid})")
-
-    def release(self) -> None:
-        if self.pid is None:
-            return
-        self.log(f"kill me (pid {self.pid})")
-        if self.fd is not None:
-            self.fd.close()
-        if self.process is not None:
-            self.process.terminate()
-
-
 class Driver:
     def __init__(
         self,
diff --git a/nixos/lib/test-driver/lib/logger.py b/nixos/lib/test-driver/lib/logger.py
index ce1a4fbf10cf..ef29d0f447ab 100644
--- a/nixos/lib/test-driver/lib/logger.py
+++ b/nixos/lib/test-driver/lib/logger.py
@@ -1,3 +1,7 @@
+"""The Logger domain knows how to present test output to users
+or machines (for automated parsing)
+"""
+
 from contextlib import contextmanager
 from typing import Tuple, Dict, Iterator
 from queue import Queue, Empty
@@ -8,12 +12,9 @@ import os
 import time
 import unicodedata
 
-import common
-
 
 class Logger:
-    def __init__(self) -> None:
-        self.enable_serial_logs = True  # switchable at runtime
+    enable_serial_logs: bool = True  # switchable at runtime
 
     def release(self) -> None:
         pass
@@ -25,10 +26,12 @@ class Logger:
         if self.enable_serial_logs:
             print(Style.DIM + message + Style.RESET_ALL)
 
+    # "default" action when the class instance itself is used as callable
     __call__ = log_machinestate
 
     @contextmanager
     def nested(self, message: str) -> Iterator[None]:
+        # during plain logging, this is a no-op
         self.log_machinestate(message)
         yield
 
@@ -62,14 +65,11 @@ class XmlLogger(Logger):
         self.xml.endElement("line")
 
     def log_machinestate(self, message: str, attributes: Dict[str, str] = {}) -> None:
-        common.eprint(message, attributes)
         self._drain_log_queue()
         self._log_line(message, attributes)
 
     def log_serial(self, message: str, attributes: Dict[str, str] = {}) -> None:
         self._enqueue((message, {"type": "serial"}))
-        if self.enable_serial_logs:
-            common.eprint(Style.DIM + message + Style.RESET_ALL)
 
     def _enqueue(self, message: Tuple[str, Dict[str, str]]) -> None:
         self.queue.put(message)
@@ -85,7 +85,6 @@ class XmlLogger(Logger):
 
     @contextmanager
     def nested(self, message: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
-        common.eprint(message)
 
         self.xml.startElement("nest", attrs={})
         self.xml.startElement("head", attributes)
diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
index 249cfdff89d8..d2254c212adf 100644
--- a/nixos/lib/test-driver/lib/machine.py
+++ b/nixos/lib/test-driver/lib/machine.py
@@ -1,3 +1,7 @@
+""" The Machine domain knows how to interact with the guest machine.
+It also knows how to start them up via (nixpkgs) start scripts / commands.
+"""
+
 from contextlib import contextmanager
 from queue import Queue
 from typing import Tuple, Any, Callable, Dict, Optional, List, Iterable, Iterator
@@ -18,6 +22,9 @@ import time
 
 from pathlib import Path
 
+# for typing
+from startcommand import StartCommand
+
 CHAR_TO_KEY = {
     "A": "shift-a",
     "N": "shift-n",
@@ -131,101 +138,9 @@ def _perform_ocr_on_screenshot(
     return model_results
 
 
-class BaseStartCommand:
-    _cmd: str
-
-    def cmd(
-        self,
-        monitor_socket_path: Path,
-        shell_socket_path: Path,
-        allow_reboot: bool = False,  # TODO: unused, legacy?
-        tty_path: Optional[Path] = None,  # TODO: currently unused
-    ) -> str:
-        tty_opts = ""
-        if tty_path is not None:
-            tty_opts += (
-                f" -chardev socket,server,nowait,id=console,path={tty_path}"
-                " -device virtconsole,chardev=console"
-            )
-        display_opts = ""
-        display_available = any(x in os.environ for x in ["DISPLAY", "WAYLAND_DISPLAY"])
-        if display_available:
-            display_opts += " -nographic"
-
-        # qemu options
-        qemu_opts = ""
-        qemu_opts += (
-            ""
-            if allow_reboot
-            else " -no-reboot"
-            " -device virtio-serial"
-            " -device virtconsole,chardev=shell"
-            " -serial stdio"
-        )
-        # TODO: qemu script already catpures this env variable, legacy?
-        qemu_opts += " " + os.environ.get("QEMU_OPTS", "")
-
-        return (
-            f"{self._cmd}"
-            f" -monitor unix:{monitor_socket_path}"
-            f" -chardev socket,id=shell,path={shell_socket_path}"
-            f"{tty_opts}{display_opts}"
-        )
-
-    @staticmethod
-    def build_environment(
-        state_dir: Path,
-        shared_dir: Path,
-    ) -> os._Environ:
-        env = os.environ
-        env.update(
-            {
-                "TMPDIR": str(state_dir),
-                "SHARED_DIR": str(shared_dir),
-                "USE_TMPDIR": "1",
-            }
-        )
-        return env
-
-    def run(
-        self,
-        state_dir: Path,
-        shared_dir: Path,
-        monitor_socket_path: Path,
-        shell_socket_path: Path,
-    ) -> subprocess.Popen:
-        return subprocess.Popen(
-            self.cmd(monitor_socket_path, shell_socket_path),
-            stdin=subprocess.DEVNULL,
-            stdout=subprocess.PIPE,
-            stderr=subprocess.STDOUT,
-            shell=True,
-            cwd=state_dir,
-            env=self.build_environment(state_dir, shared_dir),
-        )
-
-
-class NixStartScript(BaseStartCommand):
-    """A start script from nixos/modules/virtualiation/qemu-vm.nix
-
-    Note, that any dynamically appended flags in self.cmd are are passed
-    to the qemu bin by the script's final "${@}"
-    """
-
-    def __init__(self, script: str):
-        self._cmd = script
-
-    @property
-    def machine_name(self) -> str:
-        match = re.search("run-(.+)-vm$", self._cmd)
-        name = "machine"
-        if match:
-            name = match.group(1)
-        return name
-
-
 class Machine:
-    """A handle to the machine with this name"""
+    """A handle to the machine with this name, that also knows how to manage
+    the machine lifecycle with the help of a start script / command."""
 
     name: str
     log_serial: Callable
@@ -237,7 +152,7 @@ class Machine:
     monitor_path: Path
     shell_path: Path
 
-    start_command: BaseStartCommand
+    start_command: StartCommand
     keep_vm_state: bool
     allow_reboot: bool
 
@@ -257,7 +172,7 @@ class Machine:
         log_serial: Callable,
         log_machinestate: Callable,
         tmp_dir: Path,
-        start_command: BaseStartCommand,
+        start_command: StartCommand,
         name: str = "machine",
         keep_vm_state: bool = False,
         allow_reboot: bool = False,
diff --git a/nixos/lib/test-driver/lib/startcommand.py b/nixos/lib/test-driver/lib/startcommand.py
new file mode 100644
index 000000000000..ca2fa0be960e
--- /dev/null
+++ b/nixos/lib/test-driver/lib/startcommand.py
@@ -0,0 +1,112 @@
+""" The Start Command domain knows how to interact and process
+machine start scripts or command such as provided by the nix qemu modules.
+"""
+
+from typing import Optional
+import os
+import re
+import subprocess
+
+from pathlib import Path
+
+
+class StartCommand:
+    """The Base Start Command knows how to append the necesary
+    runtime qemu options as determined by a particular test driver
+    run. Any such start command is expected to hapily receive and
+    append additional qemu args.
+    """
+    _cmd: str
+
+    def cmd(
+        self,
+        monitor_socket_path: Path,
+        shell_socket_path: Path,
+        allow_reboot: bool = False,  # TODO: unused, legacy?
+        tty_path: Optional[Path] = None,  # TODO: currently unused
+    ) -> str:
+        tty_opts = ""
+        if tty_path is not None:
+            tty_opts += (
+                f" -chardev socket,server,nowait,id=console,path={tty_path}"
+                " -device virtconsole,chardev=console"
+            )
+        display_opts = ""
+        display_available = any(x in os.environ for x in ["DISPLAY", "WAYLAND_DISPLAY"])
+        if display_available:
+            display_opts += " -nographic"
+
+        # qemu options
+        qemu_opts = ""
+        qemu_opts += (
+            ""
+            if allow_reboot
+            else " -no-reboot"
+            " -device virtio-serial"
+            " -device virtconsole,chardev=shell"
+            " -serial stdio"
+        )
+        # TODO: qemu script already catpures this env variable, legacy?
+        qemu_opts += " " + os.environ.get("QEMU_OPTS", "")
+
+        return (
+            f"{self._cmd}"
+            f" -monitor unix:{monitor_socket_path}"
+            f" -chardev socket,id=shell,path={shell_socket_path}"
+            f"{tty_opts}{display_opts}"
+        )
+
+    @staticmethod
+    def build_environment(
+        state_dir: Path,
+        shared_dir: Path,
+    ) -> os._Environ:
+        env = os.environ
+        env.update(
+            {
+                "TMPDIR": str(state_dir),
+                "SHARED_DIR": str(shared_dir),
+                "USE_TMPDIR": "1",
+            }
+        )
+        return env
+
+    def run(
+        self,
+        state_dir: Path,
+        shared_dir: Path,
+        monitor_socket_path: Path,
+        shell_socket_path: Path,
+    ) -> subprocess.Popen:
+        return subprocess.Popen(
+            self.cmd(monitor_socket_path, shell_socket_path),
+            stdin=subprocess.DEVNULL,
+            stdout=subprocess.PIPE,
+            stderr=subprocess.STDOUT,
+            shell=True,
+            cwd=state_dir,
+            env=self.build_environment(state_dir, shared_dir),
+        )
+
+
+class NixStartScript(StartCommand):
+    """A start script from nixos/modules/virtualiation/qemu-vm.nix
+    that also satisfies the requirement of the BaseStartCommand.
+
+    These nix command have the particular charactersitic that the
+    machine name can be extracted out of them via a regex match.
+    (Admittedly a _very_ implicit contract, evtl. TODO fix)
+    """
+
+    def __init__(self, script: str):
+        self._cmd = script
+
+    @property
+    def machine_name(self) -> str:
+        match = re.search("run-(.+)-vm$", self._cmd)
+        name = "machine"
+        if match:
+            name = match.group(1)
+        return name
+
+
diff --git a/nixos/lib/test-driver/lib/vlan.py b/nixos/lib/test-driver/lib/vlan.py
new file mode 100644
index 000000000000..4c63919a5b9e
--- /dev/null
+++ b/nixos/lib/test-driver/lib/vlan.py
@@ -0,0 +1,73 @@
+"""The VLan knows how to manage the lifecycle of
+virtual distributed ethernet (VDE) switch for guest machines
+"""
+from typing import Optional, Callable
+import os
+import io
+import pty
+import subprocess
+
+from pathlib import Path
+
+
+class VLan:
+    """A handle to the vlan with this number, that also knows how to manage
+    it's lifecycle.
+
+    Currently, a management API is not (yet) implemented.
+    TODO: implement `vdeterm` + VDE controle plane
+    """
+
+    nr: int
+    socket_dir: Path
+    log: Callable
+
+    process: Optional[subprocess.Popen]
+    pid: Optional[int]
+    fd: Optional[io.TextIOBase]
+
+    def __init__(self, nr: int, tmp_dir: Path, log: Callable):
+        self.nr = nr
+        self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
+        # setattr workaround for mypy type checking, see: https://git.io/JGyNT
+        setattr(
+            self, "log", lambda msg: log(f"[VLAN NR {self.nr}] {msg}", {"vde": self.nr})
+        )
+
+        # TODO: don't side-effect environment here
+        os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = str(self.socket_dir)
+
+    def start(self) -> None:
+
+        self.log("start")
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
+        if not (self.socket_dir / "ctl").exists():
+            raise Exception("cannot start vde_switch")
+
+        self.log(f"running (pid {self.pid})")
+
+    def release(self) -> None:
+        if self.pid is None:
+            return
+        self.log(f"kill me (pid {self.pid})")
+        if self.fd is not None:
+            self.fd.close()
+        if self.process is not None:
+            self.process.terminate()
+
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 6b6df12c0289..05e21176f5ac 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -12,12 +12,14 @@ if __name__ == "__main__":
         help="re-use a VM state coming from a previous run",
         action="store_true",
     )
-    (cli_args, vm_scripts) = arg_parser.parse_known_args()
+    # 'rest' effectively are a list of paths to nix scripts that start the
+    # machines. They are passed as cli args after
+    (cli_args, rest) = arg_parser.parse_known_args()
 
     logger = Logger()
     if not cli_args.keep_vm_state:
         logger("Machine state will be reset. To keep it, pass --keep-vm-state")
-    driver = Driver(logger, vm_scripts, cli_args.keep_vm_state)
+    driver = Driver(logger, rest, cli_args.keep_vm_state)
 
     tic = time.time()
     driver.run_tests()
