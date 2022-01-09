From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nixos/test-driver: don't hang when vm exits unexpectedly
Date: Sun, 09 Jan 2022 17:35:31 +0000
Message-ID: <154168.patch.72faad047384@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/72faad04738463e1e8b2d16cf6fd9cc2744b4dba
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 3c0ed512b270..3a25686af8a5 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -9,6 +9,7 @@ import queue
 import re
 import shlex
 import shutil
+import select
 import socket
 import string
 import subprocess
@@ -121,8 +122,7 @@ class StartCommand:
             display_opts += " -nographic"
 
         # qemu options
-        qemu_opts = ""
-        qemu_opts += (
+        qemu_opts = (
             " -no-reboot"
             " -device virtio-serial"
             " -device virtconsole,chardev=shell"
@@ -814,8 +814,17 @@ class Machine:
             self.monitor_path,
             self.shell_path,
         )
-        self.monitor, _ = monitor_socket.accept()
-        self.shell, _ = shell_socket.accept()
+
+        def accept(sock):  # type: ignore
+            while True:
+                if self.process.poll() is not None:
+                    raise Exception("VM exited")
+                r, w, e = select.select([sock], [], [], 1)
+                for s in r:
+                    return sock.accept()
+
+        self.monitor, _ = accept(monitor_socket)
+        self.shell, _ = accept(shell_socket)
 
         # Store last serial console lines for use
         # of wait_for_console_text
