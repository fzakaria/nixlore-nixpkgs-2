From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] nixos/tests/test-driver: implement more flexible logging
Date: Wed, 02 Jun 2021 19:54:59 +0000
Message-ID: <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/c4c1647b08eb7bce70c1233073df64dd433fb0b4
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py       |  35 +++---
 nixos/lib/test-driver/lib/logger.py       | 145 ++++++++++------------
 nixos/lib/test-driver/lib/machine.py      | 106 +++++++---------
 nixos/lib/test-driver/lib/startcommand.py |   3 +-
 nixos/lib/test-driver/lib/vlan.py         |  23 ++--
 nixos/lib/test-driver/logging.yaml        |  40 ++++++
 nixos/lib/test-driver/test-driver.py      |  57 +++++----
 nixos/lib/testing-python.nix              |  11 +-
 8 files changed, 218 insertions(+), 202 deletions(-)
 create mode 100644 nixos/lib/test-driver/logging.yaml

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index 582aff103991..d12aacbecb85 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -16,14 +16,17 @@ from vlan import VLan
 from startcommand import NixStartScript
 from machine import Machine
 
-# for typing
-from logger import Logger
+from logger import nested
+import logging
+
+
+rootlog = logging.getLogger()
 
 
 class Driver:
     """A handle to the driver that sets up the environment
     and runs the tests"""
-    logger: Logger
+
     vm_scripts: List[str]
     tests: str
     keep_vm_state: bool = False
@@ -32,7 +35,6 @@ class Driver:
 
     def __init__(
         self,
-        logger: Logger,
         vm_scripts: List[str],
         tests: str,
         keep_vm_state: bool = False,
@@ -43,14 +45,13 @@ class Driver:
         Args:
             - configure_python_repl: a function to configure ptpython.repl
         """
-        self.log = logger
         self.tests = tests
 
         tmp_dir = Path(os.environ.get("TMPDIR", tempfile.gettempdir()))
         tmp_dir.mkdir(mode=0o700, exist_ok=True)
 
         self.vlans = [
-            vlan_class(int(nr), tmp_dir, logger.log_machinestate)
+            vlan_class(int(nr), tmp_dir)
             for nr in list(dict.fromkeys(os.environ.get("VLANS", "").split()))
         ]
 
@@ -63,8 +64,6 @@ class Driver:
                 start_command=cmd,
                 keep_vm_state=keep_vm_state,
                 name=cmd.machine_name,
-                log_serial=logger.log_serial,
-                log_machinestate=logger.log_machinestate,
                 tmp_dir=tmp_dir,
             )
             for cmd in cmd(vm_scripts)
@@ -72,21 +71,20 @@ class Driver:
 
         @atexit.register
         def clean_up() -> None:
-            with self.log.nested("clean up"):
+            with nested(rootlog, "clean up"):
                 for machine in self.machines:
                     machine.release()
                 for vlan in self.vlans:
                     vlan.release()
-            self.log.release()
 
     def subtest(self, name: str) -> Iterator[None]:
         """Group logs under a given test name"""
-        with self.log.nested(name):
+        with nested(rootlog, name):
             try:
                 yield
                 return True
             except:
-                self.log(f'Test "{name}" failed with error:')
+                rootlog.error(f'Test "{name}" failed with error:')
                 raise
 
     def test_symbols(self) -> Dict[str, Any]:
@@ -98,7 +96,7 @@ class Driver:
             pprint=pprint,
             os=os,
             driver=self,
-            logger=self.log,
+            logger=rootlog,
             vlans=self.vlans,
             machines=self.machines,
             start_all=self.start_all,
@@ -123,12 +121,11 @@ class Driver:
 
     def test_script(self) -> None:
         """Run the test script"""
-        with self.log.nested("run the VM test script"):
+        with nested(rootlog, "run the VM test script"):
             exec(self.tests, self.test_symbols())
 
     def run_tests(self) -> None:
-        """Run the test script (for non-interactive test runs)
-        """
+        """Run the test script (for non-interactive test runs)"""
         self.test_script()
         # TODO: Collect coverage data
         for machine in self.machines:
@@ -137,15 +134,15 @@ class Driver:
 
     def start_all(self) -> None:
         """Start all machines"""
-        with self.log.nested("start all VLans"):
+        with nested(rootlog, "start all VLans"):
             for vlan in self.vlans:
                 vlan.start()
-        with self.log.nested("start all VMs"):
+        with nested(rootlog, "start all VMs"):
             for machine in self.machines:
                 machine.start()
 
     def join_all(self) -> None:
         """Wait for all machines to shut down"""
-        with self.log.nested("wait for all VMs to finish"):
+        with nested(rootlog, "wait for all VMs to finish"):
             for machine in self.machines:
                 machine._wait_for_shutdown()
diff --git a/nixos/lib/test-driver/lib/logger.py b/nixos/lib/test-driver/lib/logger.py
index ef29d0f447ab..7e11278382d9 100644
--- a/nixos/lib/test-driver/lib/logger.py
+++ b/nixos/lib/test-driver/lib/logger.py
@@ -1,101 +1,94 @@
 """The Logger domain knows how to present test output to users
 or machines (for automated parsing)
 """
+from typing import Iterator, Dict, Any
+import contextlib
+import logging
 
-from contextlib import contextmanager
-from typing import Tuple, Dict, Iterator
-from queue import Queue, Empty
-from xml.sax.saxutils import XMLGenerator
-from colorama import Style
-import codecs
-import os
-import time
-import unicodedata
+from pythonjsonlogger import jsonlogger
 
 
-class Logger:
-    enable_serial_logs: bool = True  # switchable at runtime
+@contextlib.contextmanager
+def nested(
+    logger: logging.Logger, header: str, attrs: Dict[str, Any] = {}
+) -> Iterator[None]:
+    yield
 
-    def release(self) -> None:
-        pass
 
-    def log_machinestate(self, message: str, _: Dict[str, str] = {}) -> None:
-        print(message)
+class JsonFormatter(jsonlogger.JsonFormatter):
+    # TODO: implement nested logging as before
+    pass
 
-    def log_serial(self, message: str, _: Dict[str, str] = {}) -> None:
-        if self.enable_serial_logs:
-            print(Style.DIM + message + Style.RESET_ALL)
 
-    # "default" action when the class instance itself is used as callable
-    __call__ = log_machinestate
+# from contextlib import contextmanager
+# from typing import Tuple, Dict, Iterator
+# from queue import Queue, Empty
+# from xml.sax.saxutils import XMLGenerator
+# import codecs
+# import os
+# import time
+# import unicodedata
 
-    @contextmanager
-    def nested(self, message: str) -> Iterator[None]:
-        # during plain logging, this is a no-op
-        self.log_machinestate(message)
-        yield
+# def sanitise(message: str) -> str:
+#     return "".join(ch for ch in message if unicodedata.category(ch)[0] != "C")
 
 
-def sanitise(message: str) -> str:
-    return "".join(ch for ch in message if unicodedata.category(ch)[0] != "C")
+# class XmlLogger(Logger):
+#     def __init__(self) -> None:
+#         Logger.__init__(self)
 
+#         self.logfile = os.environ.get("LOGFILE")
+#         if self.logfile is None:
+#             raise Exception("Using XmlLogger, but LOGFILE env variable not defined")
+#         self.logfile_handle = codecs.open(self.logfile, "wb")
+#         self.xml = XMLGenerator(self.logfile_handle, encoding="utf-8")
+#         self.queue: "Queue[Tuple[str,Dict[str, str]]]" = Queue()
 
-class XmlLogger(Logger):
-    def __init__(self) -> None:
-        Logger.__init__(self)
+#         self.xml.startDocument()
+#         self.xml.startElement("logfile", attrs={})
 
-        self.logfile = os.environ.get("LOGFILE")
-        if self.logfile is None:
-            raise Exception("Using XmlLogger, but LOGFILE env variable not defined")
-        self.logfile_handle = codecs.open(self.logfile, "wb")
-        self.xml = XMLGenerator(self.logfile_handle, encoding="utf-8")
-        self.queue: "Queue[Tuple[str,Dict[str, str]]]" = Queue()
+#     def release(self) -> None:
+#         self.xml.endElement("logfile")
+#         self.xml.endDocument()
+#         self.logfile_handle.close()
 
-        self.xml.startDocument()
-        self.xml.startElement("logfile", attrs={})
+#     def _log_line(self, message: str, attributes: Dict[str, str]) -> None:
+#         self.xml.startElement("line", attributes)
+#         self.xml.characters(message)
+#         self.xml.endElement("line")
 
-    def release(self) -> None:
-        self.xml.endElement("logfile")
-        self.xml.endDocument()
-        self.logfile_handle.close()
+#     def log_machinestate(self, message: str, attributes: Dict[str, str] = {}) -> None:
+#         self._drain_log_queue()
+#         self._log_line(message, attributes)
 
-    def _log_line(self, message: str, attributes: Dict[str, str]) -> None:
-        self.xml.startElement("line", attributes)
-        self.xml.characters(message)
-        self.xml.endElement("line")
+#     def log_serial(self, message: str, attributes: Dict[str, str] = {}) -> None:
+#         self._enqueue((message, {"type": "serial"}))
 
-    def log_machinestate(self, message: str, attributes: Dict[str, str] = {}) -> None:
-        self._drain_log_queue()
-        self._log_line(message, attributes)
+#     def _enqueue(self, message: Tuple[str, Dict[str, str]]) -> None:
+#         self.queue.put(message)
 
-    def log_serial(self, message: str, attributes: Dict[str, str] = {}) -> None:
-        self._enqueue((message, {"type": "serial"}))
+#     def _drain_log_queue(self) -> None:
+#         try:
+#             while True:
+#                 item = self.queue.get_nowait()
+#                 (msg, attributes) = item
+#                 self._log_line(sanitise(msg), attributes)
+#         except Empty:
+#             pass
 
-    def _enqueue(self, message: Tuple[str, Dict[str, str]]) -> None:
-        self.queue.put(message)
+#     @contextmanager
+#     def nested(self, message: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
 
-    def _drain_log_queue(self) -> None:
-        try:
-            while True:
-                item = self.queue.get_nowait()
-                (msg, attributes) = item
-                self._log_line(sanitise(msg), attributes)
-        except Empty:
-            pass
+#         self.xml.startElement("nest", attrs={})
+#         self.xml.startElement("head", attributes)
+#         self.xml.characters(message)
+#         self.xml.endElement("head")
 
-    @contextmanager
-    def nested(self, message: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
+#         tic = time.time()
+#         self._drain_log_queue()
+#         yield
+#         self._drain_log_queue()
+#         toc = time.time()
+#         self.log_machinestate(f"({(toc-tic):.2f} seconds)")
 
-        self.xml.startElement("nest", attrs={})
-        self.xml.startElement("head", attributes)
-        self.xml.characters(message)
-        self.xml.endElement("head")
-
-        tic = time.time()
-        self._drain_log_queue()
-        yield
-        self._drain_log_queue()
-        toc = time.time()
-        self.log_machinestate(f"({(toc-tic):.2f} seconds)")
-
-        self.xml.endElement("nest")
+#         self.xml.endElement("nest")
diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
index d2254c212adf..c05f1fb3a255 100644
--- a/nixos/lib/test-driver/lib/machine.py
+++ b/nixos/lib/test-driver/lib/machine.py
@@ -22,9 +22,17 @@ import time
 
 from pathlib import Path
 
+from logger import nested
+
 # for typing
 from startcommand import StartCommand
 
+import logging
+
+ctllog = logging.getLogger("machine.CTL")
+log = logging.getLogger("machine.LOG")
+rootlog = logging.getLogger()
+
 CHAR_TO_KEY = {
     "A": "shift-a",
     "N": "shift-n",
@@ -143,9 +151,6 @@ class Machine:
     the machine lifecycle with the help of a start script / command."""
 
     name: str
-    log_serial: Callable
-    log_machinestate: Callable
-    nested: Callable
     tmp_dir: Path
     shared_dir: Path
     state_dir: Path
@@ -169,44 +174,18 @@ class Machine:
 
     def __init__(
         self,
-        log_serial: Callable,
-        log_machinestate: Callable,
         tmp_dir: Path,
         start_command: StartCommand,
         name: str = "machine",
         keep_vm_state: bool = False,
         allow_reboot: bool = False,
     ) -> None:
-        # setattr workaround for mypy type checking, see: https://git.io/JGyNT
-        setattr(
-            self,
-            "log_serial",
-            lambda msg: log_serial(f"[{name} LOG] {msg}", {"machine": name}),
-        )
-        setattr(
-            self,
-            "log_machinestate",
-            lambda msg: log_machinestate(f"[{name} MCS] {msg}", {"machine": name}),
-        )
         self.tmp_dir = tmp_dir
         self.keep_vm_state = keep_vm_state
         self.allow_reboot = allow_reboot
         self.name = name
         self.start_command = start_command
 
-        # in order to both enable plain log functions, but also nested
-        # machine state logging, check if the `log_machinestate` object
-        # has a method `nested` and provide this functionality.
-        # Ideally, just remove this logic long term and make it as  easy as
-        # possible for the user of `Machine` to provide plain standard loggers
-        @contextmanager
-        def dummy_nest(message: str) -> Iterator[None]:
-            self.log_machinestate(message)
-            yield
-
-        nest_op = getattr(self.log_machinestate, "nested", None)
-        setattr(self, "nested", (callable(nest_op) and nest_op or dummy_nest))
-
         # set up directories
         self.shared_dir = self.tmp_dir / "shared-xchg"
         self.shared_dir.mkdir(mode=0o700, exist_ok=True)
@@ -216,9 +195,7 @@ class Machine:
         self.shell_path = self.state_dir / "shell"
         if (not self.keep_vm_state) and self.state_dir.exists():
             shutil.rmtree(self.state_dir)
-            log_machinestate(  # trick: shouldn't be a machine specific log
-                f"    -> delete state @ {self.state_dir}"
-            )
+            rootlog.info(f"    -> delete state @ {self.state_dir}")
         self.state_dir.mkdir(mode=0o700, exist_ok=True)
 
     def _wait_for_monitor_prompt(self) -> str:
@@ -238,7 +215,7 @@ class Machine:
             return
 
         assert self.process
-        with self.nested("wait for the VM to power off"):
+        with nested(ctllog, "wait for the VM to power off"):
             sys.stdout.flush()
             self.process.wait()
 
@@ -251,7 +228,7 @@ class Machine:
         if self.booted:
             return
 
-        self.log_machinestate("start")
+        ctllog.info("start")
 
         def clear(path: Path) -> Path:
             if path.exists():
@@ -282,7 +259,7 @@ class Machine:
                 # Ignore undecodable bytes that may occur in boot menus
                 line = _line.decode(errors="ignore").replace("\r", "").rstrip()
                 self.last_lines.put(line)
-                self.log_serial(line)
+                log.info(line)
 
         _thread.start_new_thread(process_serial_output, ())
 
@@ -291,14 +268,14 @@ class Machine:
         self.pid = self.process.pid
         self.booted = True
 
-        self.log_machinestate(f"QEMU running (pid {self.pid})")
+        ctllog.info(f"QEMU running (pid {self.pid})")
 
     def release(self) -> None:
         """Kill this machine"""
         if self.pid is None:
             return
         assert self.process
-        self.log_machinestate(f"kill me (pid {self.pid})")
+        ctllog.info(f"kill me (pid {self.pid})")
         self.process.kill()
 
     def connect(self) -> None:
@@ -306,16 +283,16 @@ class Machine:
         if self.connected:
             return
 
-        with self.nested("wait for the VM to finish booting"):
+        with nested(ctllog, "wait for the VM to finish booting"):
             self.start()
 
             assert self.shell
-            self.log_machinestate("connect to guest root shell")
+            ctllog.info("connect to guest root shell")
             tic = time.time()
             self.shell.recv(1024)
             # TODO: Timeout
             toc = time.time()
-            self.log_machinestate(f"(took {(toc - tic):.2f} seconds)")
+            ctllog.info(f"(took {(toc - tic):.2f} seconds)")
             self.connected = True
 
     def shutdown(self) -> None:
@@ -324,7 +301,7 @@ class Machine:
             return
 
         assert self.shell
-        self.log_machinestate("regular shutdown")
+        ctllog.info("regular shutdown")
         self.shell.send("poweroff\n".encode())
         self._wait_for_shutdown()
 
@@ -333,7 +310,7 @@ class Machine:
         if not self.booted:
             return
 
-        self.log_machinestate("simulate forced crash")
+        ctllog.info("simulate forced crash")
         self.send_monitor_command("quit")
         self._wait_for_shutdown()
 
@@ -355,7 +332,7 @@ class Machine:
     def send_monitor_command(self, command: str) -> str:
         """Send a low level monitor command to this machine"""
         message = (f"{command}\n").encode()
-        self.log_machinestate("send monitor command: {command}")
+        ctllog.info("send monitor command: {command}")
         assert self.monitor
         self.monitor.send(message)
         return self._wait_for_monitor_prompt()
@@ -428,7 +405,9 @@ class Machine:
 
     def require_unit_state(self, unit: str, require_state: str = "active") -> None:
         """Wether a unit has reached a specified state ("active" by default)"""
-        with self.nested(f"check if unit ‘{unit}’ has reached state '{require_state}'"):
+        with nested(
+            ctllog, f"check if unit ‘{unit}’ has reached state '{require_state}'"
+        ):
             info = self.get_unit_info(unit)
             state = info["ActiveState"]
             if state != require_state:
@@ -462,19 +441,19 @@ class Machine:
         Should only be used during testing, not in the production test."""
         self.connect()
         assert self.shell
-        self.log("Terminal is ready (there is no prompt):")
+        ctllog.info("Terminal is ready (there is no prompt):")
         telnet = telnetlib.Telnet()
-        telnet.sock = self.shell
+        telnet.sock = self.shell  # type: ignore
         telnet.interact()
 
     def succeed(self, *commands: str) -> str:
         """Execute each command and check that it succeeds."""
         output = ""
         for command in commands:
-            with self.nested(f"must succeed: {command}"):
+            with nested(ctllog, f"must succeed: {command}"):
                 status, out = self.execute(command)
                 if status != 0:
-                    self.log_machinestate(f"output: {out}")
+                    ctllog.info(f"output: {out}")
                     raise Exception(f"command `{command}` failed (exit code {status})")
                 output += out
         return output
@@ -483,7 +462,7 @@ class Machine:
         """Execute each command and check that it fails."""
         output = ""
         for command in commands:
-            with self.nested(f"must fail: {command}"):
+            with nested(ctllog, f"must fail: {command}"):
                 (status, out) = self.execute(command)
                 if status == 0:
                     raise Exception(f"command `{command}` unexpectedly succeeded")
@@ -501,7 +480,7 @@ class Machine:
             status, output = self.execute(command)
             return status == 0
 
-        with self.nested(f"wait for success: {command}"):
+        with nested(ctllog, f"wait for success: {command}"):
             retry(check_success)
         return output
 
@@ -516,7 +495,7 @@ class Machine:
             status, output = self.execute(command)
             return status != 0
 
-        with self.nested(f"wait for failure: {command}"):
+        with nested(ctllog, f"wait for failure: {command}"):
             retry(check_failure)
         return output
 
@@ -540,18 +519,18 @@ class Machine:
             if res:
                 return res
             if last:
-                self.log_machinestate(
+                ctllog.info(
                     f"Last attempt failed to match /{regexp}/ on TTY{tty}:"
                     f"Current text was: \n\n{text}"
                 )
             return False
 
-        with self.nested(f"wait for {regexp} to appear on tty {tty}"):
+        with nested(ctllog, f"wait for {regexp} to appear on tty {tty}"):
             retry(tty_matches)
 
     def send_chars(self, chars: List[str]) -> None:
         """Send characters to this machine"""
-        with self.nested(f"send keys ‘{chars}‘"):
+        with nested(ctllog, f"send keys ‘{chars}‘"):
             for char in chars:
                 self.send_key(char)
 
@@ -562,7 +541,7 @@ class Machine:
             status, _ = self.execute(f"test -e {filename}")
             return status == 0
 
-        with self.nested(f"wait for file ‘{filename}‘"):
+        with nested(ctllog, f"wait for file ‘{filename}‘"):
             retry(check_file)
 
     def wait_for_open_port(self, port: int) -> None:
@@ -572,7 +551,7 @@ class Machine:
             status, _ = self.execute(f"nc -z localhost {port}")
             return status == 0
 
-        with self.nested(f"wait for TCP port {port}"):
+        with nested(ctllog, f"wait for TCP port {port}"):
             retry(port_is_open)
 
     def wait_for_closed_port(self, port: int) -> None:
@@ -609,7 +588,8 @@ class Machine:
             filename = Path(name)
         tmp = Path(f"{filename}.ppm")
 
-        with self.nested(
+        with nested(
+            ctllog,
             f"make screenshot {filename}",
             {"image": filename.name},
         ):
@@ -700,18 +680,18 @@ class Machine:
                     return True
 
             if last:
-                self.log_machinestate(f"Last OCR attempt failed. Text was: {variants}")
+                ctllog.info(f"Last OCR attempt failed. Text was: {variants}")
 
             return False
 
-        with self.nested(f"wait for {regex} to appear on screen"):
+        with nested(ctllog, f"wait for {regex} to appear on screen"):
             retry(screen_matches)
 
     def wait_for_console_text(self, regex: str) -> None:
         """Waits until regex matches this machine's console output.
         Can match multiple lines.
         """
-        self.log_machinestate(f"wait for {regex} to appear on console")
+        ctllog.info(f"wait for {regex} to appear on console")
         # Buffer the console output, this is needed
         # to match multiline regexes.
         console = io.StringIO()
@@ -749,7 +729,7 @@ class Machine:
             status, _ = self.execute("[ -e /tmp/.X11-unix/X0 ]")
             return status == 0
 
-        with self.nested("wait for the X11 server"):
+        with nested(ctllog, "wait for the X11 server"):
             retry(check_x)
 
     def get_window_names(self) -> List[str]:
@@ -776,14 +756,14 @@ class Machine:
             if res:
                 return res
             if last:
-                self.log_machinestate(
+                ctllog.info(
                     f"Last attempt failed to match {regexp} on the window list,"
                     " which currently contains: "
                     ", ".join(names)
                 )
             return False
 
-        with self.nested("Wait for a window to appear"):
+        with nested(ctllog, "Wait for a window to appear"):
             retry(window_is_visible)
 
     def sleep(self, secs: int) -> None:
diff --git a/nixos/lib/test-driver/lib/startcommand.py b/nixos/lib/test-driver/lib/startcommand.py
index ca2fa0be960e..807bae86f877 100644
--- a/nixos/lib/test-driver/lib/startcommand.py
+++ b/nixos/lib/test-driver/lib/startcommand.py
@@ -16,6 +16,7 @@ class StartCommand:
     run. Any such start command is expected to hapily receive and
     append additional qemu args.
     """
+
     _cmd: str
 
     def cmd(
@@ -108,5 +109,3 @@ class NixStartScript(StartCommand):
         if match:
             name = match.group(1)
         return name
-
-
diff --git a/nixos/lib/test-driver/lib/vlan.py b/nixos/lib/test-driver/lib/vlan.py
index 4c63919a5b9e..5fd6da65de28 100644
--- a/nixos/lib/test-driver/lib/vlan.py
+++ b/nixos/lib/test-driver/lib/vlan.py
@@ -1,7 +1,7 @@
 """The VLan knows how to manage the lifecycle of
 virtual distributed ethernet (VDE) switch for guest machines
 """
-from typing import Optional, Callable
+from typing import Optional
 import os
 import io
 import pty
@@ -9,6 +9,11 @@ import subprocess
 
 from pathlib import Path
 
+import logging
+
+ctllog = logging.getLogger("vlan.CTL")
+# log = logging.getLogger("vlan.LOG")
+
 
 class VLan:
     """A handle to the vlan with this number, that also knows how to manage
@@ -20,26 +25,21 @@ class VLan:
 
     nr: int
     socket_dir: Path
-    log: Callable
 
     process: Optional[subprocess.Popen]
     pid: Optional[int]
     fd: Optional[io.TextIOBase]
 
-    def __init__(self, nr: int, tmp_dir: Path, log: Callable):
+    def __init__(self, nr: int, tmp_dir: Path):
         self.nr = nr
         self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
-        # setattr workaround for mypy type checking, see: https://git.io/JGyNT
-        setattr(
-            self, "log", lambda msg: log(f"[VLAN NR {self.nr}] {msg}", {"vde": self.nr})
-        )
 
         # TODO: don't side-effect environment here
         os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = str(self.socket_dir)
 
     def start(self) -> None:
 
-        self.log("start")
+        ctllog.info("start")
         pty_master, pty_slave = pty.openpty()
 
         self.process = subprocess.Popen(
@@ -58,16 +58,15 @@ class VLan:
         assert self.process.stdout is not None
         self.process.stdout.readline()
         if not (self.socket_dir / "ctl").exists():
-            raise Exception("cannot start vde_switch")
+            ctllog.error("cannot start vde_switch")
 
-        self.log(f"running (pid {self.pid})")
+        ctllog.info(f"running (pid {self.pid})")
 
     def release(self) -> None:
         if self.pid is None:
             return
-        self.log(f"kill me (pid {self.pid})")
+        ctllog.info(f"kill me (pid {self.pid})")
         if self.fd is not None:
             self.fd.close()
         if self.process is not None:
             self.process.terminate()
-
diff --git a/nixos/lib/test-driver/logging.yaml b/nixos/lib/test-driver/logging.yaml
new file mode 100644
index 000000000000..991f9ea625f8
--- /dev/null
+++ b/nixos/lib/test-driver/logging.yaml
@@ -0,0 +1,40 @@
+version: 1
+formatters:
+    driver:
+        format: '%(message)s'
+    control:
+        format: '<%(instance)s CTRL - %(levelname)s>: %(message)s'
+    serial:
+        format: '[%(instance)s LOG - %(levelname)s]: %(message)s'
+    json:
+        class: logger.JsonFormatter
+handlers:
+    driver:
+        class: logging.StreamHandler
+        level: INFO
+        formatter: control
+        stream: ext://sys.stderr
+    control:
+        class: logging.StreamHandler
+        level: INFO
+        formatter: control
+        stream: ext://sys.stderr
+    serial:
+        class: logging.StreamHandler
+        level: INFO
+        formatter: serial
+        stream: ext://sys.stdout
+
+loggers:
+    machine.CTL: # the machine control plane
+        handlers: [control]
+    machine.LOG: # the machine logs
+        handlers: [serial]
+    vlan.CTL: # the vlan control plane
+        handlers: [control]
+    vlan.LOG: # the vlan logs
+        handlers: [serial]
+
+root:
+    level: INFO
+    handlers: [driver]
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 8fa2ab3c8139..2e97535a6929 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -2,16 +2,35 @@
 import argparse
 import time
 import os
-
+import logging.config
 import ptpython.repl
 
-from logger import Logger
+from pathlib import Path
+
 from driver import Driver
 
+import logging
+
+_ = logging.getLogger("machine.CTL")  # machine controle plane
+_ = logging.getLogger("machine.LOG")  # machine serial logs
+_ = logging.getLogger("vlan.CTL")  # vlan control plane
+_ = logging.getLogger("vlan.LOG")  # vlan serial logs
+
 if __name__ == "__main__":
-    arg_parser = argparse.ArgumentParser()
+    arg_parser = argparse.ArgumentParser(prog="@name@")
+    arg_parser.add_argument(
+        "-K",
+        "--keep-vm-state",
+        help="re-use a VM state coming from a previous run",
+        action="store_true",
+    )
+    arg_parser.add_argument(
+        "-I",
+        "--interactive",
+        help="drop into a python repl and run the tests interactively",
+        action="store_true",
+    )
     arg_parser.add_argument(
-        "-S",
         "--start-scripts",
         default=os.environ.get("startScripts"),
         required=True,
@@ -19,7 +38,6 @@ if __name__ == "__main__":
         help="start scripts for participating virtual machines",
     )
     arg_parser.add_argument(
-        "-V",
         "--vlans",
         required=True,
         default=os.environ.get("vlans"),
@@ -28,36 +46,23 @@ if __name__ == "__main__":
         help="vlans to span by the driver",
     )
     arg_parser.add_argument(
-        "-K",
-        "--keep-vm-state",
-        help="re-use a VM state coming from a previous run",
-        action="store_true",
-    )
-    arg_parser.add_argument(
-        "-I",
-        "--interactive",
-        help="drop into a python repl and run the tests interactively",
-        action="store_true",
+        "--logging-config",
+        help="provide a python config file for custom logging",
+        default=Path(__file__).parent / "logging.yaml",
     )
     arg_parser.add_argument(
         "test-script",
         default=os.environ.get("testScript"),
         help="the test script to run",
-        type=argparse.FileType('r'),
+        type=argparse.FileType("r"),
     )
 
     args = arg_parser.parse_args()
-
-    logger = Logger()
+    logging.config.fileConfig(args.logging_config)
     if not args.keep_vm_state:
-        logger("Machine state will be reset. To keep it, pass --keep-vm-state")
+        logging.info("Machine state will be reset. To keep it, pass --keep-vm-state")
 
-    driver = Driver(
-        logger,
-        args.start_scripts,
-        args.test_script,
-        args.keep_vm_state
-    )
+    driver = Driver(args.start_scripts, args.test_script, args.keep_vm_state)
 
     if not args.interactive():
         tic = time.time()
@@ -65,6 +70,6 @@ if __name__ == "__main__":
         driver.run_tests()
         driver.join_all()
         toc = time.time()
-        print(f"test script finished in {(toc-tic):.2f}s")
+        logging.info(f"test script finished in {(toc-tic):.2f}s")
     else:
         ptpython.repl.embed(driver.test_symbols(), {})
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index d7b1d5c4288c..cc652de29dea 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -23,12 +23,13 @@ rec {
       testDriverLib = ./test-driver/lib;
       ocrProg = tesseract4.override { enableLanguages = [ "eng" ]; };
       imagemagick_tiff = imagemagick_light.override { inherit libtiff; };
+      name = "nixos-test-driver";
     in
     { qemu_pkg ? pkgs.qemu_test, enableOCR ? false}: stdenv.mkDerivation {
-      name = "nixos-test-driver";
+      inherit name;
 
       nativeBuildInputs = [ makeWrapper ];
-      buildInputs = [ (python3.withPackages (p: [ p.ptpython p.colorama ])) ];
+      buildInputs = [ (python3.withPackages (p: [ p.ptpython p.python-json-logger ])) ];
       checkInputs = with python3Packages; [ pylint black mypy ];
 
       dontUnpack = true;
@@ -41,8 +42,7 @@ rec {
         from pydoc import importfile
         with open('driver-symbols', 'w') as fp:
           t = importfile("${testDriverScript}")
-          logger = t.Logger()
-          driver = t.Driver(logger, [])
+          driver = t.Driver([], "")
           test_symbols = list(driver.test_symbols().keys())
           fp.write(','.join(test_symbols))
         EOF
@@ -64,9 +64,12 @@ rec {
         ''
           mkdir -p $out/bin
           cp ${testDriverScript} $out/bin/nixos-test-driver
+          # FIX: exec -a does not work for python shebangs
+          substituteInPlace $out/bin/nixos-test-driver --subst-var name
           chmod u+x $out/bin/nixos-test-driver
 
           wrapProgram $out/bin/nixos-test-driver \
+            --argv0  ${name} \
             --prefix PYTHONPATH : ${testDriverLib} \
             --prefix PATH : "${lib.makeBinPath [ qemu_pkg vde2 netpbm coreutils ]}" \
             ${lib.optionalString enableOCR
