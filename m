From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: use attrname from nodes to refer to machines
Date: Thu, 14 Jul 2022 14:27:45 +0000
Message-ID: <181482.patch.f7845c8956f4@nixpkgs.nixlore.dev>
In-Reply-To: <181482@nixpkgs.nixlore.dev>
References: <181482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181482/commits/f7845c8956f4a9d989ced93ad523e4fdae4cc54a
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to refer to machines by the attrname for the
config in the `nodes` attrset as opposed to the `system.name`, e.g.

makeTest = {
    nodes = {
        foo = { pkgs, ... }: {
            ...
        };
        bar = { pkgs, ... }: {
            ...
        };
    };
    testScript = ''
        foo.start()
        bar.start()
        ...
    '';
}
---
 nixos/lib/test-driver/test_driver/__init__.py | 40 +++++++++++++++++--
 nixos/lib/test-driver/test_driver/driver.py   | 16 ++++----
 nixos/lib/test-driver/test_driver/machine.py  |  5 ++-
 nixos/lib/testing-python.nix                  |  9 ++---
 4 files changed, 52 insertions(+), 18 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
index 61d91c9ed654..59021a6d0439 100755
--- a/nixos/lib/test-driver/test_driver/__init__.py
+++ b/nixos/lib/test-driver/test_driver/__init__.py
@@ -33,6 +33,38 @@ class EnvDefault(argparse.Action):
         setattr(namespace, self.dest, values)
 
 
+class StoreDictKeyPair(argparse.Action):
+    """An argpars Action that puts values into a dictionary."""
+
+    def __init__(self, envvar, required=False, default=None, nargs=None, **kwargs):  # type: ignore
+        if not default and envvar:
+            if envvar in os.environ:
+                if nargs is not None and (nargs.isdigit() or nargs in ["*", "+"]):
+                    default = os.environ[envvar].split()
+                else:
+                    default = os.environ[envvar]
+                kwargs["help"] = (
+                    kwargs["help"] + f" (default from environment: {default})"
+                )
+        if required and default:
+            required = False
+        my_dict = {}
+        for kv in default.split(","):
+            k, v = kv.split("=")
+            my_dict[k] = v
+        super(StoreDictKeyPair, self).__init__(
+            default=my_dict, required=required, nargs=nargs, **kwargs
+        )
+
+    def __call__(self, parser, namespace, values, option_string=None):  # type: ignore
+        my_dict = {}
+        print("values: " + values)
+        for kv in values.split(","):
+            k, v = kv.split("=")
+            my_dict[k] = v
+        setattr(namespace, self.dest, my_dict)
+
+
 def writeable_dir(arg: str) -> Path:
     """Raises an ArgumentTypeError if the given argument isn't a writeable directory
     Note: We want to fail as early as possible if a directory isn't writeable,
@@ -65,10 +97,10 @@ def main() -> None:
     )
     arg_parser.add_argument(
         "--start-scripts",
-        metavar="START-SCRIPT",
-        action=EnvDefault,
+        action=StoreDictKeyPair,
         envvar="startScripts",
-        nargs="*",
+        dest="start_scripts",
+        metavar="MACHINE-NAME1=START-SCRIPT1,MACHINE-NAME2=START-SCRIPT2...",
         help="start scripts for participating virtual machines",
     )
     arg_parser.add_argument(
@@ -122,7 +154,7 @@ def generate_driver_symbols() -> None:
     in user's test scripts. That list is then used by pyflakes to lint those
     scripts.
     """
-    d = Driver([], [], "", Path())
+    d = Driver({}, [], "", Path())
     test_symbols = d.test_symbols()
     with open("driver-symbols", "w") as fp:
         fp.write(",".join(test_symbols.keys()))
diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index e32f6810ca87..a3def7fab73c 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -43,7 +43,7 @@ class Driver:
 
     def __init__(
         self,
-        start_scripts: List[str],
+        start_scripts: Dict[str, str],
         vlans: List[int],
         tests: str,
         out_dir: Path,
@@ -58,22 +58,22 @@ class Driver:
             vlans = list(set(vlans))
             self.vlans = [VLan(nr, tmp_dir) for nr in vlans]
 
-        def cmd(scripts: List[str]) -> Iterator[NixStartScript]:
-            for s in scripts:
-                yield NixStartScript(s)
+        def cmd(scripts: Dict[str, str]) -> Iterator[NixStartScript]:
+            for name, script in scripts.items():
+                yield NixStartScript(name, script)
 
         self.polling_conditions = []
 
         self.machines = [
             Machine(
-                start_command=cmd,
+                start_command=start_script,
                 keep_vm_state=keep_vm_state,
-                name=cmd.machine_name,
+                name=start_script.machine_name,
                 tmp_dir=tmp_dir,
                 callbacks=[self.check_polling_conditions],
                 out_dir=self.out_dir,
             )
-            for cmd in cmd(start_scripts)
+            for start_script in cmd(start_scripts)
         ]
 
     def __enter__(self) -> "Driver":
@@ -171,7 +171,7 @@ class Driver:
 
         if args.get("startCommand"):
             start_command: str = args.get("startCommand", "")
-            cmd = NixStartScript(start_command)
+            cmd = NixStartScript(None, start_command)
             name = args.get("name", cmd.machine_name)
         else:
             cmd = Machine.create_startcommand(args)  # type: ignore
diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 3ff3cf5645f8..eeb5cf810edd 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -215,11 +215,14 @@ class NixStartScript(StartCommand):
     (Admittedly a _very_ implicit contract, evtl. TODO fix)
     """
 
-    def __init__(self, script: str):
+    def __init__(self, name: Optional[str], script: str):
         self._cmd = script
+        self._name = name
 
     @property
     def machine_name(self) -> str:
+        if self._name is not None:
+            return self._name
         match = re.search("run-(.+)-vm$", self._cmd)
         name = "machine"
         if match:
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 4bb1689ffd78..600193126e45 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -83,10 +83,9 @@ rec {
             "nixos-test-driver-${testName}";
 
       vlans = map (m: m.config.virtualisation.vlans) (lib.attrValues nodes);
-      vms = map (m: m.config.system.build.vm) (lib.attrValues nodes);
 
       nodeHostNames = let
-        nodesList = map (c: c.config.system.name) (lib.attrValues nodes);
+        nodesList = (lib.attrNames nodes);
       in nodesList ++ lib.optional (lib.length nodesList == 1 && !lib.elem "machine" nodesList) "machine";
 
       # TODO: This is an implementation error and needs fixing
@@ -130,8 +129,6 @@ rec {
       ''
         mkdir -p $out/bin
 
-        vmStartScripts=($(for i in ${toString vms}; do echo $i/bin/run-*-vm; done))
-
         ${lib.optionalString (!skipTypeCheck) ''
           # prepend type hints so the test script can be type checked with mypy
           cat "${./test-script-prepend.py}" >> testScriptWithTypes
@@ -160,7 +157,9 @@ rec {
         # set defaults through environment
         # see: ./test-driver/test-driver.py argparse implementation
         wrapProgram $out/bin/nixos-test-driver \
-          --set startScripts "''${vmStartScripts[*]}" \
+          --set startScripts "${lib.concatStringsSep "," (lib.mapAttrsToList
+            (name: machine: "${name}=${machine.config.system.build.vm}/bin/run-${machine.config.system.name}-vm")
+            nodes)}" \
           --set testScript "$out/test-script" \
           --set vlans '${toString vlans}' \
           ${lib.optionalString (interactive) "--add-flags --interactive"}
