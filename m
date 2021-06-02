From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] nixos/tests/test-driver: make the driver more versatile
Date: Wed, 02 Jun 2021 19:54:58 +0000
Message-ID: <125418.patch.1b10641a4296@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/1b10641a4296ec96914de60ae1183e6c54b400e8
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py  |  28 +---
 nixos/lib/test-driver/test-driver.py |  63 +++++++--
 nixos/lib/testing-python.nix         | 199 +++++++++++++--------------
 3 files changed, 150 insertions(+), 140 deletions(-)

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index 370004bff24d..582aff103991 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -1,12 +1,12 @@
-"""The Driver knows how to initialize the test environment
-and start the tests.
+"""The Driver domain knows how to initialize the test environment,
+specifically available symbols machines & vlans, start them up
+and run the tests.
 """
 
 from contextlib import contextmanager
-from typing import Iterator, Callable, List, Dict, Any, Type
+from typing import Iterator, List, Dict, Any, Type
 import atexit
 import os
-import ptpython.repl
 import tempfile
 
 from pathlib import Path
@@ -26,9 +26,7 @@ class Driver:
     logger: Logger
     vm_scripts: List[str]
     tests: str
-    interactive: bool = False
     keep_vm_state: bool = False
-    configure_python_repl: Callable = id
     machine_class: Type[Machine] = Machine
     vlan_class: Type[VLan] = VLan
 
@@ -37,9 +35,7 @@ class Driver:
         logger: Logger,
         vm_scripts: List[str],
         tests: str,
-        interactive: bool = False,
         keep_vm_state: bool = False,
-        configure_python_repl: Callable = id,
         machine_class: Type[Machine] = Machine,
         vlan_class: Type[VLan] = VLan,
     ):
@@ -48,9 +44,7 @@ class Driver:
             - configure_python_repl: a function to configure ptpython.repl
         """
         self.log = logger
-        self.configure_python_repl = configure_python_repl
         self.tests = tests
-        self.interactive = interactive
 
         tmp_dir = Path(os.environ.get("TMPDIR", tempfile.gettempdir()))
         tmp_dir.mkdir(mode=0o700, exist_ok=True)
@@ -128,23 +122,15 @@ class Driver:
         return {**general_symbols, **machine_symbols, **vlan_symbols}
 
     def test_script(self) -> None:
-        """Run the test script from the environment ('testScript')"""
+        """Run the test script"""
         with self.log.nested("run the VM test script"):
             exec(self.tests, self.test_symbols())
 
     def run_tests(self) -> None:
-        """Run all tests from the environment ('test')
-        or drop into a python repl for interactive execution
+        """Run the test script (for non-interactive test runs)
         """
-        if not self.interactive:
-            self.test_script()
-        else:
-            ptpython.repl.embed(
-                self.test_symbols(), {}, configure=self.configure_python_repl
-            )
-
+        self.test_script()
         # TODO: Collect coverage data
-
         for machine in self.machines:
             if machine.is_up():
                 machine.execute("sync")
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index dec6cc7b947c..8fa2ab3c8139 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -3,33 +3,68 @@ import argparse
 import time
 import os
 
+import ptpython.repl
+
 from logger import Logger
 from driver import Driver
 
 if __name__ == "__main__":
     arg_parser = argparse.ArgumentParser()
+    arg_parser.add_argument(
+        "-S",
+        "--start-scripts",
+        default=os.environ.get("startScripts"),
+        required=True,
+        nargs="+",
+        help="start scripts for participating virtual machines",
+    )
+    arg_parser.add_argument(
+        "-V",
+        "--vlans",
+        required=True,
+        default=os.environ.get("vlans"),
+        nargs="+",
+        type=int,
+        help="vlans to span by the driver",
+    )
     arg_parser.add_argument(
         "-K",
         "--keep-vm-state",
         help="re-use a VM state coming from a previous run",
         action="store_true",
     )
-    # 'rest' effectively are a list of paths to nix scripts that start the
-    # machines. They are passed as cli args after
-    (cli_args, rest) = arg_parser.parse_known_args()
+    arg_parser.add_argument(
+        "-I",
+        "--interactive",
+        help="drop into a python repl and run the tests interactively",
+        action="store_true",
+    )
+    arg_parser.add_argument(
+        "test-script",
+        default=os.environ.get("testScript"),
+        help="the test script to run",
+        type=argparse.FileType('r'),
+    )
 
-    interactive = False
-    interactive_tests = os.environ.get("testScript")
-    tests = os.environ.get("tests", interactive_tests)
-    if interactive_tests is not None:
-        interactive = True
+    args = arg_parser.parse_args()
 
     logger = Logger()
-    if not cli_args.keep_vm_state:
+    if not args.keep_vm_state:
         logger("Machine state will be reset. To keep it, pass --keep-vm-state")
-    driver = Driver(logger, rest, tests, interactive, cli_args.keep_vm_state)
 
-    tic = time.time()
-    driver.run_tests()
-    toc = time.time()
-    print(f"test script finished in {(toc-tic):.2f}s")
+    driver = Driver(
+        logger,
+        args.start_scripts,
+        args.test_script,
+        args.keep_vm_state
+    )
+
+    if not args.interactive():
+        tic = time.time()
+        driver.start_all()
+        driver.run_tests()
+        driver.join_all()
+        toc = time.time()
+        print(f"test script finished in {(toc-tic):.2f}s")
+    else:
+        ptpython.repl.embed(driver.test_symbols(), {})
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index ca125d7540b9..d7b1d5c4288c 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -21,8 +21,10 @@ rec {
     let
       testDriverScript = ./test-driver/test-driver.py;
       testDriverLib = ./test-driver/lib;
+      ocrProg = tesseract4.override { enableLanguages = [ "eng" ]; };
+      imagemagick_tiff = imagemagick_light.override { inherit libtiff; };
     in
-    qemu_pkg: stdenv.mkDerivation {
+    { qemu_pkg ? pkgs.qemu_test, enableOCR ? false}: stdenv.mkDerivation {
       name = "nixos-test-driver";
 
       nativeBuildInputs = [ makeWrapper ];
@@ -63,44 +65,103 @@ rec {
           mkdir -p $out/bin
           cp ${testDriverScript} $out/bin/nixos-test-driver
           chmod u+x $out/bin/nixos-test-driver
-          # TODO: copy user script part into this file (append)
 
           wrapProgram $out/bin/nixos-test-driver \
             --prefix PYTHONPATH : ${testDriverLib} \
             --prefix PATH : "${lib.makeBinPath [ qemu_pkg vde2 netpbm coreutils ]}" \
+            ${lib.optionalString enableOCR
+              "--prefix PATH : '${ocrProg}/bin:${imagemagick_tiff}/bin'"} \
 
           install -m 0644 -vD driver-symbols $out/nix-support/driver-symbols
         '';
     };
 
   # Run an automated test suite in the given virtual network.
-  runTests = {
-    # the script that runs the network
-    driver,
-    # a source position in the format of builtins.unsafeGetAttrPos
-    # for meta.position
-    pos,
-  }:
+  runTests = { driver, pos }:
     stdenv.mkDerivation {
       name = "vm-test-run-${driver.testName}";
-
       requiredSystemFeatures = [ "kvm" "nixos-test" ];
-
       buildCommand =
         ''
           mkdir -p $out
-
-          tests='exec(os.environ["testScript"])' ${driver}/bin/nixos-test-driver
+          ${driver}/bin/nixos-test-driver
         '';
 
       passthru = driver.passthru // {
         inherit driver;
       };
-
-      inherit pos;
+      inherit pos; # for better debugging
     };
 
 
+  # Generate convenience wrappers for running the test driver
+  # has vlans, vms and test script defaulted through env variables
+  # also instantiates test script with nodes, if it's a function (contract)
+  mkDriver = { testScript, testDriverName, qemu_pkg ? pkgs.qemu_test, enableOCR ? false}:
+    let
+      build-vms = import ./build-vms.nix {
+        inherit system pkgs minimal specialArgs;
+        extraConfigurations = extraConfigurations ++ (pkgs.lib.optional (qemu_pkg != pkgs.qemu_test)
+          {
+            virtualisation.qemu.package = qemu_pkg;
+          }
+        ) ++ [(
+          {
+            # Ensure we do not use aliases. Ideally this is only set
+            # when the test framework is used by Nixpkgs NixOS tests.
+            nixpkgs.config.allowAliases = false;
+          }
+        )];
+      };
+
+      # FIXME: get this pkg from the module system
+      testDriver = mkTestDriver { inherit qemu_pkg enableOCR;};
+
+      nodes = build-vms.buildVirtualNetwork (
+        t.nodes or (if t ? machine then { machine = t.machine; } else { })
+      );
+      vlans = map (m: m.config.virtualisation.vlans) (lib.attrValues nodes);
+      vms = map (m: m.config.system.build.vm) (lib.attrValues nodes);
+
+      testScript' =
+        # Call the test script with the computed nodes.
+        if lib.isFunction testScript
+        then testScript { inherit nodes; }
+        else testScript;
+
+    in
+    lib.warnIf skipLint "Linting is disabled" (runCommand testDriverName
+      {
+        nativeBuildInputs = [ makeWrapper ];
+        testScript = testScript';
+        preferLocalBuild = true;
+        testName = name;
+        passthru = passthru // {
+          inherit nodes;
+        };
+      }
+      ''
+        mkdir -p $out/bin
+
+        vmStartScripts=($(for i in ${toString vms}; do echo $i/bin/run-*-vm; done))
+        ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-test-driver
+
+        echo -n "$testScript" > $out/test-script
+        ${lib.optionalString (!skipLint) ''
+           PYFLAKES_BUILTINS="$(
+            echo -n ${lib.escapeShellArg (lib.concatStringsSep "," nodeHostNames)},
+            < ${lib.escapeShellArg "${testDriver}/nix-support/driver-symbols"}
+           )" ${python3Packages.pyflakes}/bin/pyflakes $out/test-script
+        ''}
+
+         # set defaults through environment
+        # see: ./test-driver/test-driver.py argparse implementation
+        wrapProgram $out/bin/nixos-test-driver \
+           --set startScripts "''${vmStartScripts[*]}" \
+          --set testScript "$out/test-script" \
+          --set vlans '${toString vlans}'
+       ''); # "
+
   makeTest =
     { testScript
     , enableOCR ? false
@@ -122,100 +183,26 @@ rec {
       # This means $name can at most be 50 bytes long.
       maxTestNameLen = 50;
       testNameLen = builtins.stringLength name;
-
-
-
-      ocrProg = tesseract4.override { enableLanguages = [ "eng" ]; };
-
-      imagemagick_tiff = imagemagick_light.override { inherit libtiff; };
-
-      # Generate convenience wrappers for running the test driver
-      # interactively with the specified network, and for starting the
-      # VMs from the command line.
-      mkDriver = qemu_pkg:
-        let
-          build-vms = import ./build-vms.nix {
-            inherit system pkgs minimal specialArgs;
-            extraConfigurations = extraConfigurations ++ (pkgs.lib.optional (qemu_pkg != null)
-              {
-                virtualisation.qemu.package = qemu_pkg;
-              }
-            ) ++ [(
-              {
-                # Ensure we do not use aliases. Ideally this is only set
-                # when the test framework is used by Nixpkgs NixOS tests.
-                nixpkgs.config.allowAliases = false;
-              }
-            )];
-          };
-
-          # FIXME: get this pkg from the module system
-          testDriver = mkTestDriver (if qemu_pkg == null then pkgs.qemu_test else qemu_pkg);
-
-          nodes = build-vms.buildVirtualNetwork (
-            t.nodes or (if t ? machine then { machine = t.machine; } else { })
-          );
-          vlans = map (m: m.config.virtualisation.vlans) (lib.attrValues nodes);
-          vms = map (m: m.config.system.build.vm) (lib.attrValues nodes);
-
-          testScript' =
-            # Call the test script with the computed nodes.
-            if lib.isFunction testScript
-            then testScript { inherit nodes; }
-            else testScript;
-
-          testDriverName = with builtins;
-            if testNameLen > maxTestNameLen then
-              abort
-                ("The name of the test '${name}' must not be longer than ${toString maxTestNameLen} " +
-                  "it's currently ${toString testNameLen} characters long.")
-            else
-              "nixos-test-driver-${name}";
-        in
-        lib.warnIf skipLint "Linting is disabled" (runCommand testDriverName
-          {
-            nativeBuildInputs = [ makeWrapper ];
-            testScript = testScript';
-            preferLocalBuild = true;
-            testName = name;
-            passthru = passthru // {
-              inherit nodes;
-            };
-          }
-          ''
-            mkdir -p $out/bin
-
-            echo -n "$testScript" > $out/test-script
-            ${lib.optionalString (!skipLint) ''
-              PYFLAKES_BUILTINS="$(
-                echo -n ${lib.escapeShellArg (lib.concatStringsSep "," nodeHostNames)},
-                < ${lib.escapeShellArg "${testDriver}/nix-support/driver-symbols"}
-              )" ${python3Packages.pyflakes}/bin/pyflakes $out/test-script
-            ''}
-
-            ln -s ${testDriver}/bin/nixos-test-driver $out/bin/
-            vms=($(for i in ${toString vms}; do echo $i/bin/run-*-vm; done))
-            wrapProgram $out/bin/nixos-test-driver \
-              --add-flags "''${vms[*]}" \
-              ${lib.optionalString enableOCR
-                "--prefix PATH : '${ocrProg}/bin:${imagemagick_tiff}/bin'"} \
-              --run "export testScript=\"\$(${coreutils}/bin/cat $out/test-script)\"" \
-              --set VLANS '${toString vlans}'
-            ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-run-vms
-            wrapProgram $out/bin/nixos-run-vms \
-              --add-flags "''${vms[*]}" \
-              ${lib.optionalString enableOCR "--prefix PATH : '${ocrProg}/bin'"} \
-              --set tests 'driver.start_all(); driver.join_all();' \
-              --set VLANS '${toString vlans}' \
-              ${lib.optionalString (builtins.length vms == 1) "--set USE_SERIAL 1"}
-          ''); # "
+      testDriverName = with builtins;
+        if testNameLen > maxTestNameLen then
+          abort
+            ("The name of the test '${name}' must not be longer than ${toString maxTestNameLen} " +
+              "it's currently ${toString testNameLen} characters long.")
+        else
+          "nixos-test-driver-${name}";
 
       passMeta = drv: drv // lib.optionalAttrs (t ? meta) {
         meta = (drv.meta or { }) // t.meta;
       };
 
-      driver = mkDriver null;
-      driverInteractive = mkDriver pkgs.qemu;
+      driver = mkDriver {
+        inherit testScript testDriverName enableOCR;
+        qemu_pkg = pkgs.qemu_test;
+      };
+      driverInteractive = mkDriver {
+        inherit testScript testDriverName enableOCR;
+        qemu_pkg = pkgs.qemu;
+      };
 
       test = passMeta (runTests { inherit driver pos; });
 
@@ -283,6 +270,8 @@ rec {
         client.succeed("sync") # flush all data before pulling the plug
       '';
 
+      testDriver = mkTestDriver { inherit qemu; };
+
       vmRunCommand = writeText "vm-run" ''
         xchg=vm-state-client/xchg
         ${coreutils}/bin/mkdir $out
@@ -301,7 +290,7 @@ rec {
         unset xchg
 
         export tests='${testScript}'
-        ${mkTestDriver qemu}/bin/nixos-test-driver --keep-vm-state ${vm.config.system.build.vm}/bin/run-*-vm
+        ${testDriver}/bin/nixos-test-driver --keep-vm-state ${vm.config.system.build.vm}/bin/run-*-vm
       ''; # */
 
     in
