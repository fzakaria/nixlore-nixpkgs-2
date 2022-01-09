From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/test-driver: remove methods from Logger that are
Date: Sun, 09 Jan 2022 17:35:38 +0000
Message-ID: <154168.patch.e60a78c7de32@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/e60a78c7de32b19ffc88333309571e1a6cd0dad3
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Unused
- Don't need to be a class/static method
---
 nixos/lib/test-driver/test_driver/logger.py | 46 +++++++++------------
 nixos/tests/nixos-test-driver/driver.py     | 17 ++++++++
 nixos/tests/nixos-test-driver/low_level.py  |  5 +++
 3 files changed, 41 insertions(+), 27 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/logger.py b/nixos/lib/test-driver/test_driver/logger.py
index 5b3091a5129c..dc25272ca56d 100644
--- a/nixos/lib/test-driver/test_driver/logger.py
+++ b/nixos/lib/test-driver/test_driver/logger.py
@@ -10,6 +10,20 @@ import time
 import unicodedata
 
 
+def sanitise(message: str) -> str:
+    return "".join(ch for ch in message if unicodedata.category(ch)[0] != "C")
+
+
+def maybe_prefix(message: str, attributes: Dict[str, str]) -> str:
+    if "machine" in attributes:
+        return "{}: {}".format(attributes["machine"], message)
+    return message
+
+
+def _eprint(*args: object, **kwargs: Any) -> None:
+    print(*args, file=sys.stderr, **kwargs)
+
+
 class Logger:
     def __init__(self) -> None:
         self.logfile = os.environ.get("LOGFILE", "/dev/null")
@@ -22,23 +36,6 @@ class Logger:
 
         self._print_serial_logs = True
 
-    @staticmethod
-    def _eprint(*args: object, **kwargs: Any) -> None:
-        print(*args, file=sys.stderr, **kwargs)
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
     def log_line(self, message: str, attributes: Dict[str, str]) -> None:
         self.xml.startElement("line", attributes)
         self.xml.characters(message)
@@ -55,25 +52,20 @@ class Logger:
         sys.exit(1)
 
     def log(self, message: str, attributes: Dict[str, str] = {}) -> None:
-        self._eprint(self.maybe_prefix(message, attributes))
+        _eprint(maybe_prefix(message, attributes))
         self.drain_log_queue()
         self.log_line(message, attributes)
 
     def log_serial(self, message: str, machine: str) -> None:
-        self.enqueue({"msg": message, "machine": machine, "type": "serial"})
+        self.queue.put({"msg": message, "machine": machine, "type": "serial"})
         if self._print_serial_logs:
-            self._eprint(
-                Style.DIM + "{} # {}".format(machine, message) + Style.RESET_ALL
-            )
-
-    def enqueue(self, item: Dict[str, str]) -> None:
-        self.queue.put(item)
+            _eprint(Style.DIM + f"{machine} # {message}" + Style.RESET_ALL)
 
     def drain_log_queue(self) -> None:
         try:
             while True:
                 item = self.queue.get_nowait()
-                msg = self.sanitise(item["msg"])
+                msg = sanitise(item["msg"])
                 del item["msg"]
                 self.log_line(msg, item)
         except Empty:
@@ -81,7 +73,7 @@ class Logger:
 
     @contextmanager
     def nested(self, message: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
-        self._eprint(self.maybe_prefix(message, attributes))
+        _eprint(maybe_prefix(message, attributes))
 
         self.xml.startElement("nest", attrs={})
         self.xml.startElement("head", attributes)
diff --git a/nixos/tests/nixos-test-driver/driver.py b/nixos/tests/nixos-test-driver/driver.py
index eba33bd9cc39..2a1abd16f490 100644
--- a/nixos/tests/nixos-test-driver/driver.py
+++ b/nixos/tests/nixos-test-driver/driver.py
@@ -1,5 +1,22 @@
+# Basically everything that doesn't need a machine object to work.
+
+from test_driver import logger
+import string
+
 with subtest("subtest"):
     with must_raise("", SystemExit):
         # Logger.error uses sys.exit. TODO: is this what we want?
         with subtest("foobar"):
             raise Exception("Oops.")
+
+with subtest("Logger"):
+    with subtest("sanitise"):
+        # No-op when no special characters are present
+        assert logger.sanitise("foobar") == "foobar"
+
+        # Remove all non-printable characters
+        assert all(
+            chr(c) in string.printable
+            for c in range(128)
+            if chr(c) == logger.sanitise(chr(c))
+        )
diff --git a/nixos/tests/nixos-test-driver/low_level.py b/nixos/tests/nixos-test-driver/low_level.py
index 06c7c549309f..f885afef8f3b 100644
--- a/nixos/tests/nixos-test-driver/low_level.py
+++ b/nixos/tests/nixos-test-driver/low_level.py
@@ -1,5 +1,10 @@
 from test_driver.machine import retry
 
+with subtest("various")
+    # Test that "machine" alias is properly exported:
+    assert machine is basic
+    assert isinstance(machine, Machine)
+
 with subtest("retry"):
     # Should not throw, because we are saving it in the last go.
     with must_raise("action timed out"), no_sleep():
