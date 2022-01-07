From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/test-driver: fix #153766
Date: Fri, 07 Jan 2022 16:48:13 +0000
Message-ID: <153866.patch.4d3be91b89de@nixpkgs.nixlore.dev>
In-Reply-To: <153866@nixpkgs.nixlore.dev>
References: <153866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153866/commits/4d3be91b89de78ae18391cc004649d95ac118168
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix             |  2 +-
 nixos/lib/test-driver/test_driver/__init__.py | 13 ++++++++-
 nixos/lib/test-driver/test_driver/driver.py   |  4 ++-
 nixos/lib/test-driver/test_driver/machine.py  | 29 ++++++++++++-------
 nixos/lib/testing-python.nix                  |  2 +-
 5 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 3aee91343189..87a7d26bf997 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -14,7 +14,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "nixos-test-driver";
-  version = "1.1";
+  version = "1.1.1";
   src = ./.;
 
   propagatedBuildInputs = [ coreutils netpbm python3Packages.colorama python3Packages.ptpython qemu_pkg socat vde2 ]
diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
index 5477ab5cd038..32963fd79908 100755
--- a/nixos/lib/test-driver/test_driver/__init__.py
+++ b/nixos/lib/test-driver/test_driver/__init__.py
@@ -35,6 +35,13 @@ class EnvDefault(argparse.Action):
 
 def main() -> None:
     arg_parser = argparse.ArgumentParser(prog="nixos-test-driver")
+    arg_parser.add_argument(
+        "-o",
+        "--output-dir",
+        help="specify the directory where the output (screenshots, etc.) should be placed",
+        default=None,
+        type=Path,
+    )
     arg_parser.add_argument(
         "-K",
         "--keep-vm-state",
@@ -77,7 +84,11 @@ def main() -> None:
         rootlog.info("Machine state will be reset. To keep it, pass --keep-vm-state")
 
     with Driver(
-        args.start_scripts, args.vlans, args.testscript.read_text(), args.keep_vm_state
+        start_scripts=args.start_scripts,
+        vlans=args.vlans,
+        tests=args.testscript.read_text(),
+        keep_vm_state=args.keep_vm_state,
+        out_dir=args.output_dir,
     ) as driver:
         if args.interactive:
             ptpython.repl.embed(driver.test_symbols(), {})
diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 49a42fe5fb4e..8effdc855723 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -1,6 +1,6 @@
 from contextlib import contextmanager
 from pathlib import Path
-from typing import Any, Dict, Iterator, List, Union, Optional, Callable, ContextManager
+from typing import Any, Callable, ContextManager, Dict, Iterator, List, Optional, Union
 import os
 import tempfile
 
@@ -25,6 +25,7 @@ class Driver:
         vlans: List[int],
         tests: str,
         keep_vm_state: bool = False,
+        out_dir: Optional[Path] = None,
     ):
         self.tests = tests
 
@@ -47,6 +48,7 @@ class Driver:
                 name=cmd.machine_name,
                 tmp_dir=tmp_dir,
                 callbacks=[self.check_polling_conditions],
+                out_dir=out_dir,
             )
             for cmd in cmd(start_scripts)
         ]
diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index e050cbd7d990..2e208ab4ac06 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -302,6 +302,7 @@ class Machine:
     state_dir: Path
     monitor_path: Path
     shell_path: Path
+    out_dir: Path
 
     start_command: StartCommand
     keep_vm_state: bool
@@ -327,6 +328,7 @@ class Machine:
         self,
         tmp_dir: Path,
         start_command: StartCommand,
+        out_dir: Optional[Path] = None,
         name: str = "machine",
         keep_vm_state: bool = False,
         allow_reboot: bool = False,
@@ -339,6 +341,10 @@ class Machine:
         self.start_command = start_command
         self.callbacks = callbacks if callbacks is not None else []
 
+        if out_dir is None:
+            out_dir = Path(".")
+        self.out_dir = out_dir
+
         # set up directories
         self.shared_dir = self.tmp_dir / "shared-xchg"
         self.shared_dir.mkdir(mode=0o700, exist_ok=True)
@@ -702,19 +708,21 @@ class Machine:
             self.connected = True
 
     def screenshot(self, filename: str) -> None:
-        out_dir = os.environ.get("out", os.getcwd())
-        word_pattern = re.compile(r"^\w+$")
+        word_pattern = re.compile(r"^[\w\-]+$")
         if word_pattern.match(filename):
-            filename = os.path.join(out_dir, "{}.png".format(filename))
-        tmp = "{}.ppm".format(filename)
+            filename = f"{filename}.png"
+
+        # If filename is already absolute, out_dir is ignored.
+        out_file = (self.out_dir / Path(filename)).resolve()
+        tmp = self.tmp_dir / (out_file.stem + ".ppm")
 
         with self.nested(
-            "making screenshot {}".format(filename),
-            {"image": os.path.basename(filename)},
+            f"making screenshot {out_file}",
+            {"image": out_file.name},
         ):
-            self.send_monitor_command("screendump {}".format(tmp))
-            ret = subprocess.run("pnmtopng {} > {}".format(tmp, filename), shell=True)
-            os.unlink(tmp)
+            self.send_monitor_command(f"screendump {tmp}")
+            ret = subprocess.run(f"pnmtopng {tmp} > {out_file}", shell=True)
+            tmp.unlink()
             if ret.returncode != 0:
                 raise Exception("Cannot convert screenshot")
 
@@ -756,7 +764,6 @@ class Machine:
         all the VMs (using a temporary directory).
         """
         # Compute the source, target, and intermediate shared file names
-        out_dir = Path(os.environ.get("out", os.getcwd()))
         vm_src = Path(source)
         with tempfile.TemporaryDirectory(dir=self.shared_dir) as shared_td:
             shared_temp = Path(shared_td)
@@ -766,7 +773,7 @@ class Machine:
             # Copy the file to the shared directory inside VM
             self.succeed(make_command(["mkdir", "-p", vm_shared_temp]))
             self.succeed(make_command(["cp", "-r", vm_src, vm_intermediate]))
-            abs_target = out_dir / target_dir / vm_src.name
+            abs_target = self.out_dir / target_dir / vm_src.name
             abs_target.parent.mkdir(exist_ok=True, parents=True)
             # Copy the file from the shared directory outside VM
             if intermediate.is_dir():
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index a67040468136..dbe743342faa 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -30,7 +30,7 @@ rec {
           # effectively mute the XMLLogger
           export LOGFILE=/dev/null
 
-          ${driver}/bin/nixos-test-driver
+          ${driver}/bin/nixos-test-driver --output-dir "$out"
         '';
 
       passthru = driver.passthru // {
