From: "Matthew Kenigsberg" <matthewkenigsberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] (squash) add class structure
Date: Tue, 28 Sep 2021 17:12:34 +0000
Message-ID: <139788.patch.26fbc9e872ab@nixpkgs.nixlore.dev>
In-Reply-To: <139788@nixpkgs.nixlore.dev>
References: <139788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139788/commits/26fbc9e872ab53cd06ca86869ae618b15213038a
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index bf2635807d7d..5a3ee7c56a53 100755
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -1,4 +1,5 @@
 #! /somewhere/python3
+from abc import ABC, abstractmethod
 from contextlib import contextmanager, _GeneratorContextManager
 from queue import Queue, Empty
 from typing import Tuple, Any, Callable, Dict, Iterator, Optional, List, Iterable
@@ -389,9 +390,8 @@ class LegacyStartCommand(StartCommand):
             self._cmd += f" {qemuFlags}"
 
 
-class Machine:
-    """A handle to the machine with this name, that also knows how to manage
-    the machine lifecycle with the help of a start script / command."""
+class Machine(ABC):
+    """Minimal abstract base class that contains functions required by multiple subclasses"""
 
     name: str
     tmp_dir: pathlib.Path
@@ -1050,6 +1050,21 @@ class Machine:
         self.serial_thread.join()
 
 
+class ExecuteMixin(Machine):
+    """Contains methods that only need access to execute() in addition to the base Machine interface"""
+
+
+class MonitorMixin(Machine):
+    """Contains methods that only need access to send_monitor_command() in addition to the base Machine interface"""
+
+
+class PrivateVM(Machine):
+    """Manages a VM's lifecycle with the help of a start script / command. Only methods that require access to VM instance variables should be added here"""
+
+
+class VM(PrivateVM, MonitorMixin, ExecuteMixin):
+
+
 class VLan:
     """This class handles a VLAN that the run-vm scripts identify via its
     number handles. The network's lifetime equals the object's lifetime.
