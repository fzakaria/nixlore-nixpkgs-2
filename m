From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/test-driver: add and export Driver.must_raise
Date: Fri, 28 Jan 2022 16:04:57 +0000
Message-ID: <157161.patch.a6ef95c99c9d@nixpkgs.nixlore.dev>
In-Reply-To: <157161@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161/commits/a6ef95c99c9d11a92542f7fc27e737e4ab0a2696
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/driver.py | 29 ++++++++++++++++++++-
 nixos/lib/test-script-prepend.py            |  9 +++++++
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 786821b0cc0d..fa47017ce154 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -5,7 +5,7 @@ import tempfile
 import threading
 from contextlib import contextmanager
 from pathlib import Path
-from typing import Any, Callable, ContextManager, Dict, Iterator, List, Optional, Union
+from typing import Any
 
 from test_driver.logger import rootlog
 from test_driver.machine import Machine, NixStartScript, retry
@@ -35,6 +35,32 @@ def pythonize_name(name: str) -> str:
     return re.sub(r"^[^A-z_]|[^A-z0-9_]", "_", name)
 
 
+@contextmanager
+def must_raise(
+    regex: str,
+    exception: type[BaseException] = Exception,
+) -> Iterator[None]:
+    """Context manager that enforces that an exception is raised.
+    If no exception is raised, or the wrong kind of exception is raised,
+    or the exception string does not match the regex, an exception is raised.
+    """
+    short_desc = f"{exception.__name__} {regex!r}"
+    msg = f"Expected {short_desc}"
+
+    with rootlog.nested(f"Waiting for {short_desc}"):
+        try:
+            yield
+        except exception as e:
+            if re.search(regex, str(e)):
+                return
+            raise Exception(f"{msg}, but string {str(e)!r} did not match") from e
+        except Exception as e:
+            raise Exception(
+                f"{msg}, but {e!r} is not an instance of {exception!r}"
+            ) from e
+        raise Exception(f"{msg}, but no exception was raised")
+
+
 class Driver:
     """A handle to the driver that sets up the environment
     and runs the tests"""
@@ -125,6 +151,7 @@ class Driver:
             serial_stdout_on=self.serial_stdout_on,
             polling_condition=self.polling_condition,
             Machine=Machine,  # for typing
+            must_raise=must_raise,
         )
         machine_symbols = {pythonize_name(m.name): m for m in self.machines}
         # If there's exactly one machine, make it available under the name
diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index 15e59ce01047..f89448ca1142 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -8,6 +8,7 @@ from test_driver.logger import Logger
 from typing import Callable, Iterator, ContextManager, Optional, List, Dict, Any, Union
 from typing_extensions import Protocol
 from pathlib import Path
+import os
 
 
 class RetryProtocol(Protocol):
@@ -25,6 +26,13 @@ class PollingConditionProtocol(Protocol):
     ) -> Union[Callable[[Callable], ContextManager], ContextManager]:
         raise Exception("This is just type information for the Nix test driver")
 
+class MustRaiseProtocol(Protocol):
+    def __call__(
+        self,
+        message: str,
+        exception: type[BaseException] = Exception
+    ) -> ContextManager[None]:
+        raise Exception("This is just type information for the Nix test driver")
 
 start_all: Callable[[], None]
 subtest: Callable[[str], ContextManager[None]]
@@ -39,4 +47,5 @@ run_tests: Callable[[], None]
 join_all: Callable[[], None]
 serial_stdout_off: Callable[[], None]
 serial_stdout_on: Callable[[], None]
+must_raise: MustRaiseProtocol
 polling_condition: PollingConditionProtocol
