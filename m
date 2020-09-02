From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Wed, 02 Sep 2020 11:27:53 +0000
Message-ID: <91046.c685662053@nixpkgs.nixlore.dev>
In-Reply-To: <91046@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#issuecomment-685662053
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up. I realized this recently and worked on a fix, I totally forgot to upstream that. 

I'm still a bit unsure about the fix, I need to spend a few brain cycles to be sure it's not making things worse. I'll try to PR that soon together with the message improvement you're suggesting.

In the meantime, here's the diff I'm currently applying.

```diff
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 612bb02aaa9..bc19033277b 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -162,6 +162,11 @@ class Machine:
                 if match:
                     self.name = match.group(1)
 
+        self.logger = MachineLogAdapter(
+            logger,
+            extra=dict(machine=self.name, colour_code=next(machine_colours_iter)),
+        )
+
         self.script = args.get("startCommand", self.create_startcommand(args))
 
         tmp_dir = os.environ.get("TMPDIR", tempfile.gettempdir())
@@ -171,7 +176,10 @@ class Machine:
             os.makedirs(path, mode=0o700, exist_ok=True)
             return path
 
-        self.state_dir = create_dir("vm-state-{}".format(self.name))
+        self.state_dir = os.path.join(tmp_dir, f"vm-state-{self.name}")
+        if not args["keepVmState"]:
+            self.cleanup_statedir()
+        os.makedirs(self.state_dir, mode=0o700, exist_ok=True)
         self.shared_dir = create_dir("shared-xchg")
 
         self.booted = False
@@ -180,10 +188,6 @@ class Machine:
         self.socket = None
         self.monitor: Optional[socket.socket] = None
         self.allow_reboot = args.get("allowReboot", False)
-        self.logger = MachineLogAdapter(
-            logger,
-            extra=dict(machine=self.name, colour_code=next(machine_colours_iter)),
-        )
 
     @staticmethod
     def create_startcommand(args: Dict[str, str]) -> str:
@@ -714,8 +718,9 @@ class Machine:
         self.logger.info(f"QEMU running (pid {self.pid})")
 
     def cleanup_statedir(self) -> None:
-        self.logger.info("delete the VM state directory")
-        if os.path.isfile(self.state_dir):
+        self.logger.info(self.state_dir)
+        if os.path.isdir(self.state_dir):
+            self.logger.info(f"delete the VM state directory")
             shutil.rmtree(self.state_dir)
 
     def shutdown(self) -> None:
@@ -870,10 +875,10 @@ def main() -> None:
     for nr, vde_socket, _, _ in vde_sockets:
         os.environ["QEMU_VDE_SOCKET_{}".format(nr)] = vde_socket
 
-    machines = [create_machine({"startCommand": s}) for s in vm_scripts]
-    for machine in machines:
-        if not cli_args.keep_vm_state:
-            machine.cleanup_statedir()
+    machines = [
+        create_machine({"startCommand": s, "keepVmState": cli_args.keep_vm_state})
+        for s in vm_scripts
+    ]
     machine_eval = [
         "global {0}; {0} = machines[{1}]".format(m.name, idx)
         for idx, m in enumerate(machines)
```
