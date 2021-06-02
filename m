From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] nixos/test-driver: fix type checking
Date: Wed, 02 Jun 2021 19:54:53 +0000
Message-ID: <125418.patch.de6fe16f4606@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/de6fe16f460670150f5a574aeb2af118d5fe1e7b
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/__init__.py |   0
 nixos/lib/test-driver/lib/driver.py   |  51 ++++++++-----
 nixos/lib/test-driver/lib/logger.py   |   4 +-
 nixos/lib/test-driver/lib/machine.py  | 106 ++++++++++++++++----------
 nixos/lib/testing-python.nix          |   8 +-
 5 files changed, 102 insertions(+), 67 deletions(-)
 delete mode 100644 nixos/lib/test-driver/lib/__init__.py

diff --git a/nixos/lib/test-driver/lib/__init__.py b/nixos/lib/test-driver/lib/__init__.py
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index c013f056368b..6e78b293fe87 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -1,7 +1,8 @@
 from contextlib import contextmanager
-from typing import Iterator, Optional, Callable
+from typing import Iterator, Optional, Callable, List, Dict, Any, Type
 import atexit
 import os
+import io
 import ptpython.repl
 import pty
 import subprocess
@@ -11,23 +12,31 @@ from pathlib import Path
 from pprint import pprint
 
 from machine import Machine, NixStartScript
+# for typing
+from logger import Logger
 
 
 class VLan ():
+    nr: int
+    socket_dir: Path
+    log: Callable
+
+    process: Optional[subprocess.Popen]
+    pid: Optional[int]
+    fd: Optional[io.TextIOBase]
+
     def __init__(self, nr: int, tmp_dir: Path, log: Callable):
         self.nr = nr
         self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
-        self.log = lambda msg: log(
+        # setattr workaround for mypy type checking, see: https://git.io/JGyNT
+        setattr(self, "log", lambda msg: log(
             f"[VLAN NR {self.nr}] {msg}", {"vde": self.nr})
-
-        self.process: Optional[subprocess.Popen] = None
-        self.pid: Optional[int] = None
-        self.fd: Optional[os.file] = None
+        )
 
         # TODO: don't side-effect environment here
         os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = str(self.socket_dir)
 
-    def start(self):
+    def start(self) -> None:
 
         self.log("start")
         pty_master, pty_slave = pty.openpty()
@@ -52,7 +61,7 @@ class VLan ():
 
         self.log(f"running (pid {self.pid})")
 
-    def release(self):
+    def release(self) -> None:
         if self.pid is None:
             return
         self.log(f"kill me (pid {self.pid})")
@@ -65,12 +74,12 @@ class VLan ():
 class Driver():
     def __init__(
         self,
-        logger,
-        vm_scripts,
-        keep_vm_state=False,
-        configure_python_repl=id,
-        machine_class=Machine,
-        vlan_class=VLan,
+        logger: Logger,
+        vm_scripts: List[str],
+        keep_vm_state: bool = False,
+        configure_python_repl: Callable = id,
+        machine_class: Type[Machine] = Machine,
+        vlan_class: Type[VLan] = VLan,
     ):
         """
         Args:
@@ -83,11 +92,11 @@ class Driver():
         tmp_dir.mkdir(mode=0o700, exist_ok=True)
 
         self.vlans = [
-            vlan_class(nr, tmp_dir, logger.log_machinestate) for nr in
+            vlan_class(int(nr), tmp_dir, logger.log_machinestate) for nr in
             list(dict.fromkeys(os.environ.get("VLANS", "").split()))
         ]
 
-        def cmd(scripts):
+        def cmd(scripts: List[str]) -> Iterator[NixStartScript]:
             for s in scripts:
                 yield NixStartScript(s)
 
@@ -111,7 +120,6 @@ class Driver():
                     vlan.release()
             self.log.release()
 
-    @contextmanager
     def subtest(self, name: str) -> Iterator[None]:
         """Group logs under a given test name
         """
@@ -123,10 +131,11 @@ class Driver():
                 self.log(f'Test "{name}" failed with error:')
                 raise
 
-    def test_symbols(self):
+    def test_symbols(self) -> Dict[str, Any]:
 
-        def subtest(name):
-            self.subtest(name)
+        @contextmanager
+        def subtest(name: str) -> Iterator[None]:
+            return self.subtest(name)
 
         general_symbols = dict(
             pprint=pprint,
@@ -195,4 +204,4 @@ class Driver():
         """
         with self.log.nested("wait for all VMs to finish"):
             for machine in self.machines:
-                machine.wait_for_shutdown()
+                machine._wait_for_shutdown()
diff --git a/nixos/lib/test-driver/lib/logger.py b/nixos/lib/test-driver/lib/logger.py
index 77a2f29ac818..86ebf8d374cf 100644
--- a/nixos/lib/test-driver/lib/logger.py
+++ b/nixos/lib/test-driver/lib/logger.py
@@ -70,9 +70,9 @@ class XmlLogger(Logger):
     def log_serial(self, message: str, attributes: Dict[str, str] = {}) -> None:
         self._enqueue((message, {"type": "serial"}))
         if self.enable_serial_logs:
-            common.print(Style.DIM + message + Style.RESET_ALL)
+            common.eprint(Style.DIM + message + Style.RESET_ALL)
 
-    def _enqueue(self, message: Dict[str, str]) -> None:
+    def _enqueue(self, message: Tuple[str, Dict[str, str]]) -> None:
         self.queue.put(message)
 
     def _drain_log_queue(self) -> None:
diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
index 02391b28c9f7..7d7f8d385d0f 100644
--- a/nixos/lib/test-driver/lib/machine.py
+++ b/nixos/lib/test-driver/lib/machine.py
@@ -1,6 +1,8 @@
-from contextlib import contextmanager, _GeneratorContextManager
+from contextlib import contextmanager
 from queue import Queue
-from typing import Tuple, Any, Callable, Dict, Optional, List, Iterable
+from typing import (
+    Tuple, Any, Callable, Dict, Optional, List, Iterable, Iterator
+)
 import queue
 import io
 import _thread
@@ -16,7 +18,6 @@ import tempfile
 import telnetlib
 import time
 
-from pprint import pprint
 from pathlib import Path
 
 CHAR_TO_KEY = {
@@ -102,7 +103,7 @@ def retry(fn: Callable, timeout: int = 900) -> None:
 
 
 def _perform_ocr_on_screenshot(
-    screenshot_path: str, model_ids: Iterable[int]
+    screenshot_path: Path, model_ids: Iterable[int]
 ) -> List[str]:
     if shutil.which("tesseract") is None:
         raise Exception("OCR requested but enableOCR is false")
@@ -133,8 +134,7 @@ def _perform_ocr_on_screenshot(
 
 
 class BaseStartCommand:
-    def __init__(self):
-        pass
+    _cmd: str
 
     def cmd(
         self,
@@ -142,7 +142,7 @@ class BaseStartCommand:
         shell_socket_path: Path,
         allow_reboot: bool = False,  # TODO: unused, legacy?
         tty_path: Optional[Path] = None,  # TODO: currently unused
-    ):
+    ) -> str:
         tty_opts = ""
         if tty_path is not None:
             tty_opts += (
@@ -177,14 +177,16 @@ class BaseStartCommand:
     def build_environment(
         state_dir: Path,
         shared_dir: Path,
-    ):
-        return dict(os.environ).update(
+    ) -> os._Environ:
+        env = os.environ
+        env.update(
             {
-                "TMPDIR": state_dir,
-                "SHARED_DIR": shared_dir,
+                "TMPDIR": str(state_dir),
+                "SHARED_DIR": str(shared_dir),
                 "USE_TMPDIR": "1",
             }
         )
+        return env
 
     def run(
         self,
@@ -192,7 +194,7 @@ class BaseStartCommand:
         shared_dir: Path,
         monitor_socket_path: Path,
         shell_socket_path: Path,
-    ):
+    ) -> subprocess.Popen:
         return subprocess.Popen(
             self.cmd(monitor_socket_path, shell_socket_path),
             stdin=subprocess.DEVNULL,
@@ -215,7 +217,7 @@ class NixStartScript(BaseStartCommand):
         self._cmd = script
 
     @property
-    def machine_name(self):
+    def machine_name(self) -> str:
         match = re.search("run-(.+)-vm$", self._cmd)
         name = "machine"
         if match:
@@ -226,6 +228,31 @@ class NixStartScript(BaseStartCommand):
 class Machine:
     """A handle to the machine with this name
     """
+    name: str
+    log_serial: Callable
+    log_machinestate: Callable
+    nested: Callable
+    tmp_dir: Path
+    shared_dir: Path
+    state_dir: Path
+    monitor_path: Path
+    shell_path: Path
+
+    start_command: BaseStartCommand
+    keep_vm_state: bool
+    allow_reboot: bool
+
+    process: Optional[subprocess.Popen]
+    pid: Optional[int]
+    monitor: Optional[socket.socket]
+    shell: Optional[socket.socket]
+
+    booted: bool = False
+    connected: bool = False
+    # Store last serial console lines for use
+    # of wait_for_console_text
+    last_lines: Queue = Queue()
+
     def __init__(
         self,
         log_serial: Callable,
@@ -236,10 +263,13 @@ class Machine:
         keep_vm_state: bool = False,
         allow_reboot: bool = False,
     ) -> None:
-        self.log_serial = lambda msg: log_serial(
+        # setattr workaround for mypy type checking, see: https://git.io/JGyNT
+        setattr(self, "log_serial", lambda msg: log_serial(
             f"[{name} LOG] {msg}", {"machine": name})
-        self.log_machinestate = lambda msg: log_machinestate(
+        )
+        setattr(self, "log_machinestate", lambda msg: log_machinestate(
             f"[{name} MCS] {msg}", {"machine": name})
+        )
         self.tmp_dir = tmp_dir
         self.keep_vm_state = keep_vm_state
         self.allow_reboot = allow_reboot
@@ -252,15 +282,12 @@ class Machine:
         # Ideally, just remove this logic long term and make it as  easy as
         # possible for the user of `Machine` to provide plain standard loggers
         @contextmanager
-        def dummy_nest(message: str) -> _GeneratorContextManager:
+        def dummy_nest(message: str) -> Iterator[None]:
             self.log_machinestate(message)
             yield
 
         nest_op = getattr(self.log_machinestate, "nested", None)
-        if callable(nest_op):
-            self.nested = nest_op
-        else:
-            self.nested = dummy_nest
+        setattr(self, "nested", (callable(nest_op) and nest_op or dummy_nest))
 
         # set up directories
         self.shared_dir = (self.tmp_dir / "shared-xchg")
@@ -276,19 +303,8 @@ class Machine:
             )
         self.state_dir.mkdir(mode=0o700, exist_ok=True)
 
-        self.process: Optional[subprocess.Popen] = None
-        self.pid: Optional[int] = None
-        self.monitor: Optional[socket.socket] = None
-        self.shell: Optional[socket.socket] = None
-
-        self.booted = False
-        self.connected = False
-        # Store last serial console lines for use
-        # of wait_for_console_text
-        self.last_lines: Queue = Queue()
-
     def _wait_for_monitor_prompt(self) -> str:
-        assert self.monitor is not None
+        assert self.monitor
         answer = ""
         while True:
             undecoded_answer = self.monitor.recv(1024)
@@ -303,6 +319,7 @@ class Machine:
         if not self.booted:
             return
 
+        assert self.process
         with self.nested("wait for the VM to power off"):
             sys.stdout.flush()
             self.process.wait()
@@ -340,7 +357,8 @@ class Machine:
         self.shell, _ = shell_socket.accept()
 
         def process_serial_output() -> None:
-            assert self.process.stdout is not None
+            assert self.process
+            assert self.process.stdout
             for _line in self.process.stdout:
                 # Ignore undecodable bytes that may occur in boot menus
                 line = _line.decode(errors="ignore").replace("\r", "").rstrip()
@@ -356,11 +374,12 @@ class Machine:
 
         self.log_machinestate(f"QEMU running (pid {self.pid})")
 
-    def release(self) -> bool:
+    def release(self) -> None:
         """Kill this machine
         """
         if self.pid is None:
             return
+        assert self.process
         self.log_machinestate(f"kill me (pid {self.pid})")
         self.process.kill()
 
@@ -373,6 +392,7 @@ class Machine:
         with self.nested("wait for the VM to finish booting"):
             self.start()
 
+            assert self.shell
             self.log_machinestate("connect to guest root shell")
             tic = time.time()
             self.shell.recv(1024)
@@ -387,6 +407,7 @@ class Machine:
         if not self.booted:
             return
 
+        assert self.shell
         self.log_machinestate("regular shutdown")
         self.shell.send("poweroff\n".encode())
         self._wait_for_shutdown()
@@ -423,7 +444,7 @@ class Machine:
         """
         message = (f"{command}\n").encode()
         self.log_machinestate("send monitor command: {command}")
-        assert self.monitor is not None
+        assert self.monitor
         self.monitor.send(message)
         return self._wait_for_monitor_prompt()
 
@@ -469,7 +490,7 @@ class Machine:
 
         def tuple_from_line(line: str) -> Tuple[str, str]:
             match = line_pattern.match(line)
-            assert match is not None
+            assert match
             return match[1], match[2]
 
         return dict(
@@ -512,6 +533,7 @@ class Machine:
         """
         self.connect()
 
+        assert self.shell
         out_command = f"( {command} ); echo '|!=EOF' $?\n"
         self.shell.send(out_command.encode())
 
@@ -524,7 +546,7 @@ class Machine:
             if match:
                 output += match[1]
                 status_code = int(match[2])
-                return (status_code, pprint(output))
+                return (status_code, output)
             output += chunk
 
     def shell_interact(self) -> None:
@@ -672,15 +694,17 @@ class Machine:
         """
         self.wait_for_unit(jobname)
 
-    def screenshot(self, filename: str) -> None:
+    def screenshot(self, name: str) -> None:
         """Take a screenshot from this machine and place it in
         the current directory under the specified filename
         (or into $out when called from within a derivation)
         """
         out_dir = Path(os.environ.get("out", Path.cwd()))
         word_pattern = re.compile(r"^\w+$")
-        if word_pattern.match(filename):
-            filename = out_dir / f"{filename}.png"
+        if word_pattern.match(name):
+            filename = out_dir / f"{name}.png"
+        else:
+            filename = Path(name)
         tmp = Path(f"{filename}.ppm")
 
         with self.nested(
@@ -757,7 +781,7 @@ class Machine:
 
     def _get_screen_text_variants(self, model_ids: Iterable[int]) -> List[str]:
         with tempfile.TemporaryDirectory() as tmpdir:
-            screenshot_path = tmpdir / "ppm"
+            screenshot_path = Path(tmpdir) / "ppm"
             self.send_monitor_command(f"screendump {screenshot_path}")
             return _perform_ocr_on_screenshot(screenshot_path, model_ids)
 
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index c3985348b412..ca125d7540b9 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -51,9 +51,11 @@ rec {
         PYTHONPATH="${testDriverLib}:$PYTHONPATH"
         mypy --disallow-untyped-defs \
              --no-implicit-optional \
-             --ignore-missing-imports ${testDriverScript}
-        pylint --errors-only ${testDriverScript}
-        black --check --diff ${testDriverScript}
+             --ignore-missing-imports \
+             ${testDriverScript} $(find ${testDriverLib} -type f)
+
+        pylint --errors-only ${testDriverScript} $(find ${testDriverLib} -type f)
+        black --check --diff ${testDriverScript} $(find ${testDriverLib} -type f)
       '';
 
       installPhase =
