From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] nixos/tests/test-driver: fixups - various
Date: Wed, 02 Jun 2021 19:55:02 +0000
Message-ID: <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/75750bc905bd3123a693da6d78b1fb7928d132a3
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/common.py  |  6 ------
 nixos/lib/test-driver/lib/driver.py  | 24 +++++++-----------------
 nixos/lib/test-driver/test-driver.py |  4 +++-
 nixos/lib/testing-python.nix         | 27 +++++++++++++++++----------
 4 files changed, 27 insertions(+), 34 deletions(-)
 delete mode 100644 nixos/lib/test-driver/lib/common.py

diff --git a/nixos/lib/test-driver/lib/common.py b/nixos/lib/test-driver/lib/common.py
deleted file mode 100644
index 184c2f8e29b7..000000000000
--- a/nixos/lib/test-driver/lib/common.py
+++ /dev/null
@@ -1,6 +0,0 @@
-from typing import Any
-import sys
-
-
-def eprint(*args: object, **kwargs: Any) -> None:
-    print(*args, file=sys.stderr, **kwargs)
diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index d12aacbecb85..4a9d8cb5dfe0 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -27,46 +27,36 @@ class Driver:
     """A handle to the driver that sets up the environment
     and runs the tests"""
 
-    vm_scripts: List[str]
     tests: str
-    keep_vm_state: bool = False
-    machine_class: Type[Machine] = Machine
-    vlan_class: Type[VLan] = VLan
+    vlans: List[VLan]
+    machines: List[Machine]
 
     def __init__(
         self,
-        vm_scripts: List[str],
+        start_scripts: List[str],
+        vlans: List[int],
         tests: str,
         keep_vm_state: bool = False,
-        machine_class: Type[Machine] = Machine,
-        vlan_class: Type[VLan] = VLan,
     ):
-        """
-        Args:
-            - configure_python_repl: a function to configure ptpython.repl
-        """
         self.tests = tests
 
         tmp_dir = Path(os.environ.get("TMPDIR", tempfile.gettempdir()))
         tmp_dir.mkdir(mode=0o700, exist_ok=True)
 
-        self.vlans = [
-            vlan_class(int(nr), tmp_dir)
-            for nr in list(dict.fromkeys(os.environ.get("VLANS", "").split()))
-        ]
+        self.vlans = [VLan(nr, tmp_dir) for nr in vlans]
 
         def cmd(scripts: List[str]) -> Iterator[NixStartScript]:
             for s in scripts:
                 yield NixStartScript(s)
 
         self.machines = [
-            machine_class(
+            Machine(
                 start_command=cmd,
                 keep_vm_state=keep_vm_state,
                 name=cmd.machine_name,
                 tmp_dir=tmp_dir,
             )
-            for cmd in cmd(vm_scripts)
+            for cmd in cmd(start_scripts)
         ]
 
         @atexit.register
diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 2e97535a6929..af41a7239447 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -62,7 +62,9 @@ if __name__ == "__main__":
     if not args.keep_vm_state:
         logging.info("Machine state will be reset. To keep it, pass --keep-vm-state")
 
-    driver = Driver(args.start_scripts, args.test_script, args.keep_vm_state)
+    driver = Driver(
+        args.start_scripts, args.vlans, args.test_script, args.keep_vm_state
+    )
 
     if not args.interactive():
         tic = time.time()
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 6f965c57e72f..0ab5a0021b78 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -16,16 +16,19 @@ rec {
 
   inherit pkgs;
 
-
-  mkTestDriver =
+  # Reifies and kcoorectly wraps the python test driver for
+  # the respective qemu version and with or without ocr support
+  mkTestDriver = {
+      qemu_pkg ? pkgs.qemu_test
+    , enableOCR ? false
+  }:
     let
       testDriverScript = ./test-driver/test-driver.py;
       testDriverLib = ./test-driver/lib;
       ocrProg = tesseract4.override { enableLanguages = [ "eng" ]; };
       imagemagick_tiff = imagemagick_light.override { inherit libtiff; };
       name = "nixos-test-driver";
-    in
-    { qemu_pkg ? pkgs.qemu_test, enableOCR ? false}: stdenv.mkDerivation {
+    in  stdenv.mkDerivation {
       inherit name;
 
       nativeBuildInputs = [ makeWrapper ];
@@ -42,7 +45,7 @@ rec {
         from pydoc import importfile
         with open('driver-symbols', 'w') as fp:
           t = importfile("${testDriverScript}")
-          driver = t.Driver([], "")
+          driver = t.Driver([], [], "")
           test_symbols = list(driver.test_symbols().keys())
           fp.write(','.join(test_symbols))
         EOF
@@ -132,7 +135,12 @@ rec {
       vlans = map (m: m.config.virtualisation.vlans) (lib.attrValues nodes);
       vms = map (m: m.config.system.build.vm) (lib.attrValues nodes);
 
-      nodeHostNames = map (c: c.config.system.name) (lib.attrValues nodes);
+      dynamicSymbols = (
+        map (c: c.config.system.name) (lib.attrValues nodes)
+      ) ++ (
+        map (n: "vlan${n}") vlans
+      );
+
       invalidNodeNames = lib.filter
         (node: builtins.match "^[A-z_]([A-z0-9_]+)?$" node == null)
         (builtins.attrNames nodes);
@@ -168,12 +176,10 @@ rec {
         vmStartScripts=($(for i in ${toString vms}; do echo $i/bin/run-*-vm; done))
         ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-test-driver
 
-        echo ${lib.concatStringsSep "," nodeHostNames} > $out/nodenames
-
         echo -n "$testScript" > $out/test-script
         ${lib.optionalString (!skipLint) ''
            PYFLAKES_BUILTINS="$(
-            echo -n ${lib.escapeShellArg (lib.concatStringsSep "," nodeHostNames)},
+            echo -n ${lib.escapeShellArg (lib.concatStringsSep "," dynamicSymbols)},
             < ${lib.escapeShellArg "${testDriver}/nix-support/driver-symbols"}
            )" ${python3Packages.pyflakes}/bin/pyflakes $out/test-script
         ''}
@@ -184,8 +190,9 @@ rec {
           --set startScripts "''${vmStartScripts[*]}" \
           --set testScript "$out/test-script" \
           --set vlans '${toString vlans}'
-       ''); # "
+       '');
 
+  # Make a full-blown test
   makeTest =
     { testScript
     , enableOCR ? false
