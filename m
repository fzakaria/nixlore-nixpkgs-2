From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use JSON to pass start_scripts from nix to python
Date: Thu, 14 Jul 2022 14:27:46 +0000
Message-ID: <181482.patch.998380da7ffb@nixpkgs.nixlore.dev>
In-Reply-To: <181482@nixpkgs.nixlore.dev>
References: <181482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181482/commits/998380da7ffbea736448374b9ae6c81b4624f180
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/__init__.py | 42 +++----------------
 nixos/lib/testing-python.nix                  |  6 +--
 2 files changed, 8 insertions(+), 40 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
index 59021a6d0439..43bcd35d2bf7 100755
--- a/nixos/lib/test-driver/test_driver/__init__.py
+++ b/nixos/lib/test-driver/test_driver/__init__.py
@@ -1,5 +1,6 @@
 from pathlib import Path
 import argparse
+import json
 import ptpython.repl
 import os
 import time
@@ -33,38 +34,6 @@ class EnvDefault(argparse.Action):
         setattr(namespace, self.dest, values)
 
 
-class StoreDictKeyPair(argparse.Action):
-    """An argpars Action that puts values into a dictionary."""
-
-    def __init__(self, envvar, required=False, default=None, nargs=None, **kwargs):  # type: ignore
-        if not default and envvar:
-            if envvar in os.environ:
-                if nargs is not None and (nargs.isdigit() or nargs in ["*", "+"]):
-                    default = os.environ[envvar].split()
-                else:
-                    default = os.environ[envvar]
-                kwargs["help"] = (
-                    kwargs["help"] + f" (default from environment: {default})"
-                )
-        if required and default:
-            required = False
-        my_dict = {}
-        for kv in default.split(","):
-            k, v = kv.split("=")
-            my_dict[k] = v
-        super(StoreDictKeyPair, self).__init__(
-            default=my_dict, required=required, nargs=nargs, **kwargs
-        )
-
-    def __call__(self, parser, namespace, values, option_string=None):  # type: ignore
-        my_dict = {}
-        print("values: " + values)
-        for kv in values.split(","):
-            k, v = kv.split("=")
-            my_dict[k] = v
-        setattr(namespace, self.dest, my_dict)
-
-
 def writeable_dir(arg: str) -> Path:
     """Raises an ArgumentTypeError if the given argument isn't a writeable directory
     Note: We want to fail as early as possible if a directory isn't writeable,
@@ -97,11 +66,10 @@ def main() -> None:
     )
     arg_parser.add_argument(
         "--start-scripts",
-        action=StoreDictKeyPair,
+        metavar='{"MACHINE-NAME1": "START-SCRIPT1","MACHINE-NAME2":"START-SCRIPT2"...}',
+        action=EnvDefault,
         envvar="startScripts",
-        dest="start_scripts",
-        metavar="MACHINE-NAME1=START-SCRIPT1,MACHINE-NAME2=START-SCRIPT2...",
-        help="start scripts for participating virtual machines",
+        help="JSON dict from machine names to start scripts for participating virtual machines",
     )
     arg_parser.add_argument(
         "--vlans",
@@ -133,7 +101,7 @@ def main() -> None:
         rootlog.info("Machine state will be reset. To keep it, pass --keep-vm-state")
 
     with Driver(
-        args.start_scripts,
+        json.loads(args.start_scripts),
         args.vlans,
         args.testscript.read_text(),
         args.output_directory.resolve(),
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 600193126e45..e3a08ce6469f 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -157,9 +157,9 @@ rec {
         # set defaults through environment
         # see: ./test-driver/test-driver.py argparse implementation
         wrapProgram $out/bin/nixos-test-driver \
-          --set startScripts "${lib.concatStringsSep "," (lib.mapAttrsToList
-            (name: machine: "${name}=${machine.config.system.build.vm}/bin/run-${machine.config.system.name}-vm")
-            nodes)}" \
+          --set startScripts ${lib.escapeShellArg (builtins.toJSON (lib.mapAttrs
+            (name: machine: "${machine.config.system.build.vm}/bin/run-${machine.config.system.name}-vm")
+            nodes))} \
           --set testScript "$out/test-script" \
           --set vlans '${toString vlans}' \
           ${lib.optionalString (interactive) "--add-flags --interactive"}
