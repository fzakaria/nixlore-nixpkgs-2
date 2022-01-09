From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nixos/test-driver: simplifiy Machine.execute
Date: Sun, 09 Jan 2022 17:35:37 +0000
Message-ID: <154168.patch.be1c47056905@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/be1c4705690593eba61248774f40cde6c2b57fbf
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 23 +++++++++++---------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 1370a894a8d9..4ccf9a21c145 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -475,6 +475,13 @@ class Machine:
                 break
         return "".join(output_buffer)
 
+    def _shell_send(self, command: str) -> str:
+        command += "\n"
+        assert self.shell
+        self.shell.send(command.encode())
+        output = self._next_newline_closed_block_from_shell()
+        return output
+
     def execute(
         self,
         command: str,
@@ -491,19 +498,15 @@ class Machine:
         if timeout is not None:
             command = f"timeout {timeout} sh -c {shlex.quote(command)}"
 
-        out_command = f"( set -euo pipefail; {command} ) | (base64 --wrap 0; echo)\n"
-        assert self.shell
-        self.shell.send(out_command.encode())
+        command = f"( set -euo pipefail; {command} ) | (base64 --wrap 0; echo)"
 
         # Get the output
-        output = base64.b64decode(self._next_newline_closed_block_from_shell())
-
-        if not check_return:
-            return (-1, output.decode())
+        output = base64.b64decode(self._shell_send(command))
 
-        # Get the return code
-        self.shell.send("echo ${PIPESTATUS[0]}\n".encode())
-        rc = int(self._next_newline_closed_block_from_shell().strip())
+        rc = -1
+        if check_return:
+            # Get the return code
+            rc = int(self._shell_send("echo ${PIPESTATUS[0]}"))
 
         return (rc, output.decode())
 
