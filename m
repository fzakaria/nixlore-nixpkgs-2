From: "Matthew Kenigsberg" <matthewkenigsberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] (squash) replace Machine with VM
Date: Tue, 28 Sep 2021 17:12:40 +0000
Message-ID: <139788.patch.0811ba4fdd31@nixpkgs.nixlore.dev>
In-Reply-To: <139788@nixpkgs.nixlore.dev>
References: <139788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139788/commits/0811ba4fdd31a032dd258dc09698d13b03bc4e1b
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 642c622214f7..22ab1bce5b48 100755
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -1081,14 +1081,14 @@ class VM(PrivateVM, MonitorMixin, ExecuteMixin):
         self,
         tmp_dir: pathlib.Path,
         start_command: StartCommand,
-        name: str = "machine",
+        name: str = "VM",
         keep_vm_state: bool = False,
     ) -> None:
         Machine.__init__(self, name)
         PrivateVM.__init__(self, tmp_dir, start_command, keep_vm_state)
 
     def __repr__(self) -> str:
-        return f"<Machine '{self.name}'>"
+        return f"<VM '{self.name}'>"
 
 
 class VLan:
@@ -1148,7 +1148,7 @@ class Driver:
 
     tests: str
     vlans: List[VLan]
-    machines: List[Machine]
+    machines: List[VM]
 
     def __init__(
         self,
@@ -1170,7 +1170,7 @@ class Driver:
                 yield NixStartScript(s)
 
         self.machines = [
-            Machine(
+            VM(
                 start_command=cmd,
                 keep_vm_state=keep_vm_state,
                 name=cmd.machine_name,
@@ -1277,7 +1277,7 @@ class Driver:
             cmd = Machine.create_startcommand(args)  # type: ignore
             name = args.get("name", "machine")
 
-        return Machine(
+        return VM(
             tmp_dir=tmp_dir,
             start_command=cmd,
             name=name,
