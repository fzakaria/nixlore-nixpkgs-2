From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] nixos/test-driver: refactor logging adapter ga use stdandard logging by default
Date: Wed, 02 Jun 2021 19:54:41 +0000
Message-ID: <125418.patch.84dc92156414@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/84dc9215641448be94441a23df083d21bed80957
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py  |  87 ++---------------------
 nixos/lib/test-driver/lib/logger.py  | 102 +++++++++++++++++++++++++++
 nixos/lib/test-driver/lib/machine.py |  62 +++++++++-------
 nixos/lib/test-driver/test-driver.py |   8 ++-
 nixos/lib/testing-python.nix         |   2 +-
 5 files changed, 148 insertions(+), 113 deletions(-)
 create mode 100644 nixos/lib/test-driver/lib/logger.py

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index 925a60bc4185..480ab4bf7ef1 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -1,10 +1,6 @@
 from contextlib import contextmanager
-from queue import Queue, Empty
-from typing import Tuple, Any, Dict, Iterator
-from xml.sax.saxutils import XMLGenerator
-from colorama import Style
+from typing import Iterator, Optional
 import atexit
-import codecs
 import os
 import ptpython.repl
 import pty
@@ -12,9 +8,7 @@ import re
 import subprocess
 import sys
 import tempfile
-import time
 import traceback
-import unicodedata
 
 import common
 
@@ -54,7 +48,8 @@ class Driver():
                 "keepVmState": keep_vm_state,
                 "name": name,
                 "redirectSerial": os.environ.get("USE_SERIAL", "0") == "1",
-                "log": self.log,
+                "log_serial": log.log_serial,
+                "log_machinestate": log.log_machinestate,
                 "tmp_dir": tmp_dir,
             }
             return self.machine_class(machine_config_modifier(args))
@@ -68,7 +63,7 @@ class Driver():
                     machine.release()
                 for _, _, process, _ in vde_sockets:
                     process.terminate()
-            self.log.close()
+            self.log.release()
 
     @contextmanager
     def subtest(self, name: str) -> Iterator[None]:
@@ -77,7 +72,7 @@ class Driver():
                 yield
                 return True
             except Exception as e:
-                self.log.log(f'Test "{name}" failed with error: "{e}"')
+                self.log(f'Test "{name}" failed with error: "{e}"')
                 raise e
 
         return False
@@ -153,75 +148,3 @@ class Driver():
             raise Exception("cannot start vde_switch")
 
         return (vlan_nr, vde_socket, vde_process, fd)
-
-
-class Logger:
-    def __init__(self) -> None:
-        self.logfile = os.environ.get("LOGFILE", "/dev/null")
-        self.logfile_handle = codecs.open(self.logfile, "wb")
-        self.xml = XMLGenerator(self.logfile_handle, encoding="utf-8")
-        self.queue: "Queue[Dict[str, str]]" = Queue()
-
-        self.xml.startDocument()
-        self.xml.startElement("logfile", attrs={})
-
-        self.enable_serial_logs = True  # switchable at runtime
-
-    def close(self) -> None:
-        self.xml.endElement("logfile")
-        self.xml.endDocument()
-        self.logfile_handle.close()
-
-    def sanitise(self, message: str) -> str:
-        return "".join(ch for ch in message if unicodedata.category(ch)[0] != "C")
-
-    def maybe_prefix(self, message: str, attributes: Dict[str, str]) -> str:
-        if "machine" in attributes:
-            return "{}: {}".format(attributes["machine"], message)
-        return message
-
-    def log_line(self, message: str, attributes: Dict[str, str]) -> None:
-        self.xml.startElement("line", attributes)
-        self.xml.characters(message)
-        self.xml.endElement("line")
-
-    def log(self, message: str, attributes: Dict[str, str] = {}) -> None:
-        common.eprint(self.maybe_prefix(message, attributes))
-        self.drain_log_queue()
-        self.log_line(message, attributes)
-
-    def log_serial(self, message: str, machine: str) -> None:
-        self.enqueue({"msg": message, "machine": machine, "type": "serial"})
-        if self._print_serial_logs:
-            common.eprint(Style.DIM + "{} # {}".format(machine, message) + Style.RESET_ALL)
-
-    def enqueue(self, item: Dict[str, str]) -> None:
-        self.queue.put(item)
-
-    def drain_log_queue(self) -> None:
-        try:
-            while True:
-                item = self.queue.get_nowait()
-                msg = self.sanitise(item["msg"])
-                del item["msg"]
-                self.log_line(msg, item)
-        except Empty:
-            pass
-
-    @contextmanager
-    def nested(self, message: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
-        common.eprint(self.maybe_prefix(message, attributes))
-
-        self.xml.startElement("nest", attrs={})
-        self.xml.startElement("head", attributes)
-        self.xml.characters(message)
-        self.xml.endElement("head")
-
-        tic = time.time()
-        self.drain_log_queue()
-        yield
-        self.drain_log_queue()
-        toc = time.time()
-        self.log("({:.2f} seconds)".format(toc - tic))
-
-        self.xml.endElement("nest")
diff --git a/nixos/lib/test-driver/lib/logger.py b/nixos/lib/test-driver/lib/logger.py
new file mode 100644
index 000000000000..9ad2fcb46cc0
--- /dev/null
+++ b/nixos/lib/test-driver/lib/logger.py
@@ -0,0 +1,102 @@
+from contextlib import contextmanager
+from typing import Tuple, Dict, Iterator
+from queue import Queue, Empty
+from xml.sax.saxutils import XMLGenerator
+from colorama import Style
+import codecs
+import os
+import time
+import unicodedata
+
+import common
+
+
+class Logger:
+    def __init__(self) -> None:
+        self.enable_serial_logs = True  # switchable at runtime
+
+    def release(self) -> None:
+        pass
+
+    def log_machinestate(self, message: str, _: Dict[str, str] = {}) -> None:
+        print(message)
+
+    def log_serial(self, message: str, _: Dict[str, str] = {}) -> None:
+        if self.enable_serial_logs:
+            print(Style.DIM + message + Style.RESET_ALL)
+
+    __call__ = log_machinestate
+
+    @contextmanager
+    def nested(self, message: str) -> Iterator[None]:
+        self.log_machinestate(message)
+        yield
+
+
+class XmlLogger(Logger):
+    def __init__(self) -> None:
+        Logger.__init__(self)
+
+        self.logfile = os.environ.get("LOGFILE")
+        if self.logfile is None:
+            raise Exception(
+                "Using XmlLogger, but LOGFILE env variable not defined")
+        self.logfile_handle = codecs.open(self.logfile, "wb")
+        self.xml = XMLGenerator(self.logfile_handle, encoding="utf-8")
+        self.queue: "Queue[Tuple[str,Dict[str, str]]]" = Queue()
+
+        self.xml.startDocument()
+        self.xml.startElement("logfile", attrs={})
+
+    def release(self) -> None:
+        self.xml.endElement("logfile")
+        self.xml.endDocument()
+        self.logfile_handle.close()
+
+    def _sanitise(self, message: str) -> str:
+        return "".join(ch for ch in message if unicodedata.category(ch)[0] != "C")
+
+    def _log_line(self, message: str, attributes: Dict[str, str]) -> None:
+        self.xml.startElement("line", attributes)
+        self.xml.characters(message)
+        self.xml.endElement("line")
+
+    def log_machinestate(self, message: str, attributes: Dict[str, str] = {}) -> None:
+        common.eprint(message, attributes)
+        self._drain_log_queue()
+        self._log_line(message, attributes)
+
+    def log_serial(self, message: str, attributes: Dict[str, str] = {}) -> None:
+        self._enqueue((message, {"type": "serial"}))
+        if self.enable_serial_logs:
+            common.print(Style.DIM + message + Style.RESET_ALL)
+
+    def _enqueue(self, message: Dict[str, str]) -> None:
+        self.queue.put(message)
+
+    def _drain_log_queue(self) -> None:
+        try:
+            while True:
+                item = self.queue.get_nowait()
+                (msg, attributes) = item
+                self.log_line(self._sanitise(msg), attributes)
+        except Empty:
+            pass
+
+    @contextmanager
+    def nested(self, message: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
+        common.eprint(message)
+
+        self.xml.startElement("nest", attrs={})
+        self.xml.startElement("head", attributes)
+        self.xml.characters(message)
+        self.xml.endElement("head")
+
+        tic = time.time()
+        self.drain_log_queue()
+        yield
+        self.drain_log_queue()
+        toc = time.time()
+        self.log("({:.2f} seconds)".format(toc - tic))
+
+        self.xml.endElement("nest")
diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
index 256ce3ab477a..49998699bcb2 100644
--- a/nixos/lib/test-driver/lib/machine.py
+++ b/nixos/lib/test-driver/lib/machine.py
@@ -1,4 +1,4 @@
-from contextlib import _GeneratorContextManager
+from contextlib import contextmanager, _GeneratorContextManager
 from queue import Queue
 from typing import Tuple, Any, Callable, Dict, Optional, List, Iterable
 import queue
@@ -133,12 +133,31 @@ def _perform_ocr_on_screenshot(
 class Machine:
     def __init__(self, args: Dict[str, Any]) -> None:
         self.name = args.get("name") or "machine"
-        self.logger = args["log"]
+        self.log_serial = lambda msg: args["log_serial"](
+            f"[{self.name} LOG] {msg}", {"machine": self.name})
+        self.log_machinestate = lambda msg: args["log_machinestate"](
+            f"[{self.name} MSC] {msg}", {"machine": self.name})
         self.script = args.get("startCommand", self.create_startcommand(args))
 
         # Can be used in child classes
         self.tmp_dir = args["tmp_dir"]
 
+        # in order to both enable plain log functions, but also nested
+        # machine state logging, check if the `log_machinestate` object
+        # has a method `nested` and provide this functionality.
+        # Ideally, just remove this logic long term and make it as  easy as
+        # possible for the user of `Machine` to provide plain standard loggers
+        @contextmanager
+        def dummy_nest(message: str) -> _GeneratorContextManager:
+            self.log_machinestate(message)
+            yield
+
+        nest_op = getattr(self.log_machinestate, "nested", None)
+        if callable(nest_op):
+            self.nested = nest_op
+        else:
+            self.nested = dummy_nest
+
         def create_dir(name: str) -> str:
             path = os.path.join(self.tmp_dir, name)
             os.makedirs(path, mode=0o700, exist_ok=True)
@@ -161,7 +180,7 @@ class Machine:
     def release(self):
         if self.pid is not None:
             self.process.kill()
-            self.logger.log("killing {} (pid {})".format(self.name, self.pid))
+            self.log_machinestate("killing {} (pid {})".format(self.name, self.pid))
 
     @staticmethod
     def create_startcommand(args: Dict[str, str]) -> str:
@@ -218,17 +237,6 @@ class Machine:
     def is_up(self) -> bool:
         return self.booted and self.connected
 
-    def log(self, msg: str) -> None:
-        self.logger.log(msg, {"machine": self.name})
-
-    def log_serial(self, msg: str) -> None:
-        self.logger.log_serial(msg, self.name)
-
-    def nested(self, msg: str, attrs: Dict[str, str] = {}) -> _GeneratorContextManager:
-        my_attrs = {"machine": self.name}
-        my_attrs.update(attrs)
-        return self.logger.nested(msg, my_attrs)
-
     def wait_for_monitor_prompt(self) -> str:
         assert self.monitor is not None
         answer = ""
@@ -243,7 +251,7 @@ class Machine:
 
     def send_monitor_command(self, command: str) -> str:
         message = ("{}\n".format(command)).encode()
-        self.log("sending monitor command: {}".format(command))
+        self.log_machinestate("sending monitor command: {}".format(command))
         assert self.monitor is not None
         self.monitor.send(message)
         return self.wait_for_monitor_prompt()
@@ -355,7 +363,7 @@ class Machine:
             with self.nested("must succeed: {}".format(command)):
                 (status, out) = self.execute(command)
                 if status != 0:
-                    self.log("output: {}".format(out))
+                    self.log_machinestate("output: {}".format(out))
                     raise Exception(
                         "command `{}` failed (exit code {})".format(command, status)
                     )
@@ -433,7 +441,7 @@ class Machine:
         def tty_matches(last: bool) -> bool:
             text = self.get_tty_text(tty)
             if last:
-                self.log(
+                self.log_machinestate(
                     f"Last chance to match /{regexp}/ on TTY{tty}, "
                     f"which currently contains: {text}"
                 )
@@ -493,8 +501,8 @@ class Machine:
             # TODO: Timeout
             toc = time.time()
 
-            self.log("connected to guest root shell")
-            self.log("(connecting took {:.2f} seconds)".format(toc - tic))
+            self.log_machinestate("connected to guest root shell")
+            self.log_machinestate("(connecting took {:.2f} seconds)".format(toc - tic))
             self.connected = True
 
     def screenshot(self, filename: str) -> None:
@@ -595,7 +603,7 @@ class Machine:
                     return True
 
             if last:
-                self.log("Last OCR attempt failed. Text was: {}".format(variants))
+                self.log_machinestate("Last OCR attempt failed. Text was: {}".format(variants))
 
             return False
 
@@ -603,7 +611,7 @@ class Machine:
             retry(screen_matches)
 
     def wait_for_console_text(self, regex: str) -> None:
-        self.log("waiting for {} to appear on console".format(regex))
+        self.log_machinestate("waiting for {} to appear on console".format(regex))
         # Buffer the console output, this is needed
         # to match multiline regexes.
         console = io.StringIO()
@@ -626,7 +634,7 @@ class Machine:
         if self.booted:
             return
 
-        self.log("starting vm")
+        self.log_machinestate("starting vm")
 
         def create_socket(path: str) -> socket.socket:
             if os.path.exists(path):
@@ -710,13 +718,13 @@ class Machine:
         self.pid = self.process.pid
         self.booted = True
 
-        self.log("QEMU running (pid {})".format(self.pid))
+        self.log_machinestate("QEMU running (pid {})".format(self.pid))
 
     def cleanup_statedir(self) -> None:
         if os.path.isdir(self.state_dir):
             shutil.rmtree(self.state_dir)
-            self.logger.log(f"deleting VM state directory {self.state_dir}")
-            self.logger.log("if you want to keep the VM state, pass --keep-vm-state")
+            self.log_machinestate(f"deleting VM state directory {self.state_dir}")
+            self.log_machinestate("if you want to keep the VM state, pass --keep-vm-state")
 
     def shutdown(self) -> None:
         if not self.booted:
@@ -729,7 +737,7 @@ class Machine:
         if not self.booted:
             return
 
-        self.log("forced crash")
+        self.log_machinestate("forced crash")
         self.send_monitor_command("quit")
         self.wait_for_shutdown()
 
@@ -763,7 +771,7 @@ class Machine:
         def window_is_visible(last_try: bool) -> bool:
             names = self.get_window_names()
             if last_try:
-                self.log(
+                self.log_machinestate(
                     "Last chance to match {} on the window list,".format(regexp)
                     + " which currently contains: "
                     + ", ".join(names)
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index d01191b04bcc..333a823b0287 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -1,8 +1,10 @@
 #! /somewhere/python3
 import argparse
 import time
+
 from machine import Machine
-from driver import Logger, Driver
+from logger import Logger
+from driver import Driver
 
 
 if __name__ == "__main__":
@@ -15,9 +17,9 @@ if __name__ == "__main__":
     )
     (cli_args, vm_scripts) = arg_parser.parse_known_args()
 
-    log = Logger()
+    logger = Logger()
 
-    driver = Driver(Machine, log, vm_scripts, cli_args.keep_vm_state)
+    driver = Driver(Machine, logger, vm_scripts, cli_args.keep_vm_state)
     driver.export_symbols()
 
     tic = time.time()
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 283f7d461918..f360b9443e1c 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -82,7 +82,7 @@ rec {
         ''
           mkdir -p $out
 
-          LOGFILE=/dev/null tests='exec(os.environ["testScript"])' ${driver}/bin/nixos-test-driver
+          tests='exec(os.environ["testScript"])' ${driver}/bin/nixos-test-driver
         '';
 
       passthru = driver.passthru // {
