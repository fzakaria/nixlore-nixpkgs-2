From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] [WIP]: nixosTests.nixos-test-driver
Date: Sun, 09 Jan 2022 17:35:32 +0000
Message-ID: <154168.patch.944085578a8d@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/944085578a8dedeeb1b33cdef261c704b3a27a14
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/.coveragerc             |   5 +
 nixos/lib/test-driver/.gitignore              |   1 +
 nixos/lib/test-driver/mutmut_config.py        |   4 +
 nixos/lib/test-driver/run_mutmut.sh           |  12 ++
 nixos/lib/testing-python.nix                  | 197 +++++++++---------
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/nixos-test-driver/common.py       |  37 ++++
 .../nixos-test-driver/coverage-driver.nix     |  39 ++++
 nixos/tests/nixos-test-driver/default.nix     |  71 +++++++
 nixos/tests/nixos-test-driver/driver.py       |   5 +
 nixos/tests/nixos-test-driver/files.py        |  40 ++++
 nixos/tests/nixos-test-driver/low_level.py    |  41 ++++
 nixos/tests/nixos-test-driver/machines.nix    |  22 ++
 nixos/tests/nixos-test-driver/networking.py   |  24 +++
 nixos/tests/nixos-test-driver/ocr.py          |   4 +
 .../nixos-test-driver/polling_condition.py    |  58 ++++++
 nixos/tests/nixos-test-driver/power.py        |  11 +
 nixos/tests/nixos-test-driver/systemd.py      |   6 +
 nixos/tests/nixos-test-driver/tty.py          |  26 +++
 nixos/tests/nixos-test-driver/x11.py          |  25 +++
 20 files changed, 535 insertions(+), 94 deletions(-)
 create mode 100644 nixos/lib/test-driver/.coveragerc
 create mode 100644 nixos/lib/test-driver/.gitignore
 create mode 100644 nixos/lib/test-driver/mutmut_config.py
 create mode 100755 nixos/lib/test-driver/run_mutmut.sh
 create mode 100644 nixos/tests/nixos-test-driver/common.py
 create mode 100644 nixos/tests/nixos-test-driver/coverage-driver.nix
 create mode 100644 nixos/tests/nixos-test-driver/default.nix
 create mode 100644 nixos/tests/nixos-test-driver/driver.py
 create mode 100644 nixos/tests/nixos-test-driver/files.py
 create mode 100644 nixos/tests/nixos-test-driver/low_level.py
 create mode 100644 nixos/tests/nixos-test-driver/machines.nix
 create mode 100644 nixos/tests/nixos-test-driver/networking.py
 create mode 100644 nixos/tests/nixos-test-driver/ocr.py
 create mode 100644 nixos/tests/nixos-test-driver/polling_condition.py
 create mode 100644 nixos/tests/nixos-test-driver/power.py
 create mode 100644 nixos/tests/nixos-test-driver/systemd.py
 create mode 100644 nixos/tests/nixos-test-driver/tty.py
 create mode 100644 nixos/tests/nixos-test-driver/x11.py

diff --git a/nixos/lib/test-driver/.coveragerc b/nixos/lib/test-driver/.coveragerc
new file mode 100644
index 000000000000..ac895dbef65d
--- /dev/null
+++ b/nixos/lib/test-driver/.coveragerc
@@ -0,0 +1,5 @@
+[paths]
+source =
+  ./test_driver/
+  /build/test_driver/
+  **/site-packages/test_driver/
diff --git a/nixos/lib/test-driver/.gitignore b/nixos/lib/test-driver/.gitignore
new file mode 100644
index 000000000000..60953211ec69
--- /dev/null
+++ b/nixos/lib/test-driver/.gitignore
@@ -0,0 +1 @@
+.mutmut-cache
diff --git a/nixos/lib/test-driver/mutmut_config.py b/nixos/lib/test-driver/mutmut_config.py
new file mode 100644
index 000000000000..d84a0a0461a9
--- /dev/null
+++ b/nixos/lib/test-driver/mutmut_config.py
@@ -0,0 +1,4 @@
+def pre_mutation(context):
+    line = context.current_source_line.strip()
+    if line.startswith("self.log") or line.startswith("raise") or ".nested" in line:
+        context.skip = True
diff --git a/nixos/lib/test-driver/run_mutmut.sh b/nixos/lib/test-driver/run_mutmut.sh
new file mode 100755
index 000000000000..89e128d12ef2
--- /dev/null
+++ b/nixos/lib/test-driver/run_mutmut.sh
@@ -0,0 +1,12 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=../../.. -p black python3Packages.mutmut python3Packages.coverage -i bash
+
+set -euxo pipefail
+
+coverage combine --keep $(nix-build ../../.. -A nixosTests.nixos-test-driver)
+
+mutmut run \
+    --runner "nix build -f ../../.. nixosTests.nixos-test-driver" \
+    --paths-to-mutate "./test_driver/machine.py" \
+    --use-coverage \
+    --post-mutation "black test_driver -q"
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 3d89e5484d16..85211ad4a141 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -43,25 +43,26 @@ rec {
   # Generate convenience wrappers for running the test driver
   # has vlans, vms and test script defaulted through env variables
   # also instantiates test script with nodes, if it's a function (contract)
-  setupDriverForTest = {
-      testScript
+  setupDriverForTest =
+    { testScript
     , testName
     , nodes
     , qemu_pkg ? pkgs.qemu_test
     , enableOCR ? false
     , skipLint ? false
-    , passthru ? {}
+    , passthru ? { }
     , interactive ? false
-  }:
+    , testDriverEdit ? _: x: x
+    }:
     let
       # Reifies and correctly wraps the python test driver for
       # the respective qemu version and with or without ocr support
-      testDriver = pkgs.callPackage ./test-driver {
+      testDriver = testDriverEdit pkgs (pkgs.callPackage ./test-driver {
         inherit enableOCR;
         qemu_pkg = qemu_test;
         imagemagick_light = imagemagick_light.override { inherit libtiff; };
         tesseract4 = tesseract4.override { enableLanguages = [ "eng" ]; };
-      };
+      });
 
 
       testDriverName =
@@ -72,20 +73,23 @@ rec {
           # This means $name can at most be 50 bytes long.
           maxTestNameLen = 50;
           testNameLen = builtins.stringLength testName;
-        in with builtins;
-          if testNameLen > maxTestNameLen then
-            abort
-              ("The name of the test '${testName}' must not be longer than ${toString maxTestNameLen} " +
-                "it's currently ${toString testNameLen} characters long.")
-          else
-            "nixos-test-driver-${testName}";
+        in
+        with builtins;
+        if testNameLen > maxTestNameLen then
+          abort
+            ("The name of the test '${testName}' must not be longer than ${toString maxTestNameLen} " +
+              "it's currently ${toString testNameLen} characters long.")
+        else
+          "nixos-test-driver-${testName}";
 
       vlans = map (m: m.config.virtualisation.vlans) (lib.attrValues nodes);
       vms = map (m: m.config.system.build.vm) (lib.attrValues nodes);
 
-      nodeHostNames = let
-        nodesList = map (c: c.config.system.name) (lib.attrValues nodes);
-      in nodesList ++ lib.optional (lib.length nodesList == 1) "machine";
+      nodeHostNames =
+        let
+          nodesList = map (c: c.config.system.name) (lib.attrValues nodes);
+        in
+        nodesList ++ lib.optional (lib.length nodesList == 1) "machine";
 
       # TODO: This is an implementation error and needs fixing
       # the testing famework cannot legitimately restrict hostnames further
@@ -110,39 +114,40 @@ rec {
         This is an IMPLEMENTATION ERROR and needs to be fixed. Meanwhile,
         please stick to alphanumeric chars and underscores as separation.
       ''
-    else lib.warnIf skipLint "Linting is disabled" (runCommand testDriverName
-      {
-        inherit testName;
-        nativeBuildInputs = [ makeWrapper ];
-        testScript = testScript';
-        preferLocalBuild = true;
-        passthru = passthru // {
-          inherit nodes;
-        };
-      }
-      ''
-        mkdir -p $out/bin
-
-        vmStartScripts=($(for i in ${toString vms}; do echo $i/bin/run-*-vm; done))
-        echo -n "$testScript" > $out/test-script
-        ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-test-driver
-
-        ${testDriver}/bin/generate-driver-symbols
-        ${lib.optionalString (!skipLint) ''
-          PYFLAKES_BUILTINS="$(
-            echo -n ${lib.escapeShellArg (lib.concatStringsSep "," nodeHostNames)},
-            < ${lib.escapeShellArg "driver-symbols"}
-          )" ${python3Packages.pyflakes}/bin/pyflakes $out/test-script
-        ''}
-
-        # set defaults through environment
-        # see: ./test-driver/test-driver.py argparse implementation
-        wrapProgram $out/bin/nixos-test-driver \
-          --set startScripts "''${vmStartScripts[*]}" \
-          --set testScript "$out/test-script" \
-          --set vlans '${toString vlans}' \
-          ${lib.optionalString (interactive) "--add-flags --interactive"}
-      '');
+    else
+      lib.warnIf skipLint "Linting is disabled" (runCommand testDriverName
+        {
+          inherit testName;
+          nativeBuildInputs = [ makeWrapper ];
+          testScript = testScript';
+          preferLocalBuild = true;
+          passthru = passthru // {
+            inherit nodes;
+          };
+        }
+        ''
+          mkdir -p $out/bin
+
+          vmStartScripts=($(for i in ${toString vms}; do echo $i/bin/run-*-vm; done))
+          echo -n "$testScript" > $out/test-script
+          ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-test-driver
+
+          ${testDriver}/bin/generate-driver-symbols
+          ${lib.optionalString (!skipLint) ''
+            PYFLAKES_BUILTINS="$(
+              echo -n ${lib.escapeShellArg (lib.concatStringsSep "," nodeHostNames)},
+              < ${lib.escapeShellArg "driver-symbols"}
+            )" ${python3Packages.pyflakes}/bin/pyflakes $out/test-script
+          ''}
+
+          # set defaults through environment
+          # see: ./test-driver/test-driver.py argparse implementation
+          wrapProgram $out/bin/nixos-test-driver \
+            --set startScripts "''${vmStartScripts[*]}" \
+            --set testScript "$out/test-script" \
+            --set vlans '${toString vlans}' \
+            ${lib.optionalString (interactive) "--add-flags --interactive"}
+        '');
 
   # Make a full-blown test
   makeTest =
@@ -151,12 +156,13 @@ rec {
     , name ? "unnamed"
       # Skip linting (mainly intended for faster dev cycles)
     , skipLint ? false
-    , passthru ? {}
+    , passthru ? { }
+    , testDriverEdit ? _: x: x
     , # For meta.position
       pos ? # position used in error messages and for meta.position
-        (if t.meta.description or null != null
-          then builtins.unsafeGetAttrPos "description" t.meta
-          else builtins.unsafeGetAttrPos "testScript" t)
+      (if t.meta.description or null != null
+      then builtins.unsafeGetAttrPos "description" t.meta
+      else builtins.unsafeGetAttrPos "testScript" t)
     , ...
     } @ t:
     let
@@ -170,52 +176,54 @@ rec {
 
           build-vms = import ./build-vms.nix {
             inherit system lib pkgs minimal specialArgs;
-            extraConfigurations = extraConfigurations ++ [(
-              { config, ... }:
-              {
-                virtualisation.qemu.package = qemu_pkg;
-
-                # Make sure all derivations referenced by the test
-                # script are available on the nodes. When the store is
-                # accessed through 9p, this isn't important, since
-                # everything in the store is available to the guest,
-                # but when building a root image it is, as all paths
-                # that should be available to the guest has to be
-                # copied to the image.
-                virtualisation.additionalPaths =
-                  lib.optional
-                    # A testScript may evaluate nodes, which has caused
-                    # infinite recursions. The demand cycle involves:
-                    #   testScript -->
-                    #   nodes -->
-                    #   toplevel -->
-                    #   additionalPaths -->
-                    #   hasContext testScript' -->
-                    #   testScript (ad infinitum)
-                    # If we don't need to build an image, we can break this
-                    # cycle by short-circuiting when useNixStoreImage is false.
-                    (config.virtualisation.useNixStoreImage && builtins.hasContext testScript')
-                    (pkgs.writeStringReferencesToFile testScript');
-
-                # Ensure we do not use aliases. Ideally this is only set
-                # when the test framework is used by Nixpkgs NixOS tests.
-                nixpkgs.config.allowAliases = false;
-              }
-            )];
+            extraConfigurations = extraConfigurations ++ [
+              (
+                { config, ... }:
+                {
+                  virtualisation.qemu.package = qemu_pkg;
+
+                  # Make sure all derivations referenced by the test
+                  # script are available on the nodes. When the store is
+                  # accessed through 9p, this isn't important, since
+                  # everything in the store is available to the guest,
+                  # but when building a root image it is, as all paths
+                  # that should be available to the guest has to be
+                  # copied to the image.
+                  virtualisation.additionalPaths =
+                    lib.optional
+                      # A testScript may evaluate nodes, which has caused
+                      # infinite recursions. The demand cycle involves:
+                      #   testScript -->
+                      #   nodes -->
+                      #   toplevel -->
+                      #   additionalPaths -->
+                      #   hasContext testScript' -->
+                      #   testScript (ad infinitum)
+                      # If we don't need to build an image, we can break this
+                      # cycle by short-circuiting when useNixStoreImage is false.
+                      (config.virtualisation.useNixStoreImage && builtins.hasContext testScript')
+                      (pkgs.writeStringReferencesToFile testScript');
+
+                  # Ensure we do not use aliases. Ideally this is only set
+                  # when the test framework is used by Nixpkgs NixOS tests.
+                  nixpkgs.config.allowAliases = false;
+                }
+              )
+            ];
           };
         in
-          build-vms.buildVirtualNetwork (
-              t.nodes or (if t ? machine then { machine = t.machine; } else { })
-          );
+        build-vms.buildVirtualNetwork (
+          t.nodes or (if t ? machine then { machine = t.machine; } else { })
+        );
 
       driver = setupDriverForTest {
-        inherit testScript enableOCR skipLint passthru;
+        inherit testScript enableOCR skipLint passthru testDriverEdit;
         testName = name;
         qemu_pkg = pkgs.qemu_test;
         nodes = nodes pkgs.qemu_test;
       };
       driverInteractive = setupDriverForTest {
-        inherit testScript enableOCR skipLint passthru;
+        inherit testScript enableOCR skipLint passthru testDriverEdit;
         testName = name;
         qemu_pkg = pkgs.qemu;
         nodes = nodes pkgs.qemu;
@@ -227,12 +235,13 @@ rec {
           passMeta = drv: drv // lib.optionalAttrs (t ? meta) {
             meta = (drv.meta or { }) // t.meta;
           };
-        in passMeta (runTests { inherit driver pos driverInteractive; });
+        in
+        passMeta (runTests { inherit driver pos driverInteractive; });
 
     in
-      test // {
-        inherit test driver driverInteractive nodes;
-      };
+    test // {
+      inherit test driver driverInteractive nodes;
+    };
 
   abortForFunction = functionName: abort ''The ${functionName} function was
     removed because it is not an essential part of the NixOS testing
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 62bc8acef606..5028492ad2d3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -352,6 +352,7 @@ in
   nixops = handleTest ./nixops/default.nix {};
   nixos-generate-config = handleTest ./nixos-generate-config.nix {};
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
+  nixos-test-driver = handleTest ./nixos-test-driver {};
   node-red = handleTest ./node-red.nix {};
   nomad = handleTest ./nomad.nix {};
   novacomd = handleTestOn ["x86_64-linux"] ./novacomd.nix {};
diff --git a/nixos/tests/nixos-test-driver/common.py b/nixos/tests/nixos-test-driver/common.py
new file mode 100644
index 000000000000..39202586cbd3
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/common.py
@@ -0,0 +1,37 @@
+from subprocess import check_call
+from contextlib import contextmanager
+from pathlib import Path
+
+exampleDir = Path("/tmp/exampleDir")
+exampleDir.mkdir(parents=True, exist_ok=True)
+
+exampleFile = exampleDir / "exampleFile"
+exampleFile.write_bytes(bytes(range(256)))
+assert exampleFile.exists()
+
+
+def host_files_same(path1, path2):
+    return check_call(["diff", path1, path2])
+
+
+@contextmanager
+def must_raise(exception_text, exception_class=Exception):
+    try:
+        yield
+    except exception_class as e:
+        if exception_text in str(e):
+            return
+    raise Exception(f"Expected exception {repr(exception_text)}")
+
+
+@contextmanager
+def no_sleep():
+    import time
+
+    old_sleep = time.sleep
+    time.sleep = lambda x: None
+    yield
+    time.sleep = old_sleep
+
+
+start_all()
diff --git a/nixos/tests/nixos-test-driver/coverage-driver.nix b/nixos/tests/nixos-test-driver/coverage-driver.nix
new file mode 100644
index 000000000000..d986c6d038c7
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/coverage-driver.nix
@@ -0,0 +1,39 @@
+pkgs: driver:
+let
+  coverage-rc = pkgs.writeText "coverage.rc" ''
+    [run]
+    include =
+        **/site-packages/test_driver/*
+  '';
+
+  coverage = "${pkgs.python39Packages.coverage}/bin/coverage";
+
+  pythonButItsCoverage = pkgs.writeScript "python-coverage" ''
+    #!${pkgs.runtimeShell}
+    set -euxo pipefail
+    COVERAGE_RCFILE=${coverage-rc} ${coverage} run -- "$@"
+    RETURN_CODE=$?
+
+    if whoami | grep "nixbld"; then
+      cp .coverage $out
+    fi
+
+    exit $RETURN_CODE
+  '';
+
+  coverageDriver = pkgs.runCommand "test-driver-coverage" { } ''
+    mkdir -p $out/bin
+    cat \
+      <(echo "#!${pythonButItsCoverage}") \
+      ${driver}/bin/.nixos-test-driver-wrapped \
+      > $out/bin/.nixos-test-driver-wrapped
+    sed "s@${driver}@$out@" ${driver}/bin/nixos-test-driver > $out/bin/nixos-test-driver
+    chmod +x $out/bin/nixos-test-driver
+    chmod +x $out/bin/.nixos-test-driver-wrapped
+    # exit 1
+  '';
+in
+pkgs.symlinkJoin {
+  name = "${driver.name}-coverage";
+  paths = [ coverageDriver driver ];
+}
diff --git a/nixos/tests/nixos-test-driver/default.nix b/nixos/tests/nixos-test-driver/default.nix
new file mode 100644
index 000000000000..199062049d51
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/default.nix
@@ -0,0 +1,71 @@
+# All tests that don't need a specific config go here.
+
+{ pkgs, ... }:
+
+let
+  lib = pkgs.lib;
+  machines = import ./machines.nix;
+  mkTest =
+    name:
+    { script
+    , nodes ? { inherit (machines) basic; }
+    , enableOCR ? false
+    }:
+    import ../make-test-python.nix
+      ({ pkgs, ... }: {
+        inherit name nodes enableOCR;
+
+        testScript = builtins.readFile (pkgs.runCommand "testScript.py"
+          { preferLocalBuild = true; }
+          ''
+            cat ${./common.py} ${script} > $out
+          '');
+
+        testDriverEdit = import ./coverage-driver.nix;
+      })
+      { inherit pkgs; };
+
+  combineCoverage = ps: pkgs.runCommand "coverage"
+    {
+      nativeBuildInputs = [ pkgs.python3Packages.coverage ];
+      coverageFiles = map (p: "${p}/.coverage") ps;
+      preferLocalBuild = true;
+    }
+    ''
+      COVERAGE_RCFILE=${../../lib/test-driver/.coveragerc} coverage combine --keep $coverageFiles
+      cp .coverage $out
+    '';
+
+  tests = lib.mapAttrs mkTest {
+    low-level = { script = ./low_level.py; };
+    systemd = { script = ./systemd.py; };
+    files = { script = ./files.py; };
+    power = { script = ./power.py; };
+    polling-condition = { script = ./polling_condition.py; };
+    driver = {
+      nodes = { };
+      script = ./driver.py;
+    };
+    tty = {
+      nodes = { inherit (machines) tty; };
+      script = ./tty.py;
+    };
+    ocr = {
+      nodes = { inherit (machines) x11; };
+      script = ./ocr.py;
+      enableOCR = true;
+    };
+    networking = {
+      nodes = { inherit (machines) client server; };
+      script = ./networking.py;
+    };
+    x11 = {
+      nodes = { inherit (machines) x11; };
+      script = ./x11.py;
+    };
+  };
+
+  combined = combineCoverage (lib.attrValues tests) // tests;
+in
+
+combined
diff --git a/nixos/tests/nixos-test-driver/driver.py b/nixos/tests/nixos-test-driver/driver.py
new file mode 100644
index 000000000000..eba33bd9cc39
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/driver.py
@@ -0,0 +1,5 @@
+with subtest("subtest"):
+    with must_raise("", SystemExit):
+        # Logger.error uses sys.exit. TODO: is this what we want?
+        with subtest("foobar"):
+            raise Exception("Oops.")
diff --git a/nixos/tests/nixos-test-driver/files.py b/nixos/tests/nixos-test-driver/files.py
new file mode 100644
index 000000000000..ac18c16bea45
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/files.py
@@ -0,0 +1,40 @@
+from tempfile import TemporaryDirectory
+
+out = Path(os.environ.get("out", "."))
+
+with subtest("File copy methods"):
+    for method in [machine.copy_from_host, machine.copy_from_host_via_shell]:
+        with subtest(
+            f"{method.__name__}/copy_from_vm (file)"
+        ), TemporaryDirectory() as tmpdir:
+            method(exampleFile, "/tmp/file")
+            machine.copy_from_vm("/tmp/file", tmpdir)
+            host_files_same(exampleFile, Path(tmpdir, "file"))
+            machine.succeed("rm /tmp/file")
+
+    with subtest("copy_from_host/copy_from_vm (dir)"), TemporaryDirectory() as tmpdir:
+        machine.copy_from_host(exampleDir, "/tmp/dir")
+        machine.copy_from_vm("/tmp/dir", tmpdir)
+        host_files_same(exampleFile, Path(tmpdir, "dir", "exampleFile"))
+        machine.succeed("rm -r /tmp/dir")
+
+    with subtest("copy_from_vm"):
+        machine.succeed("touch /tmp/file")
+        machine.copy_from_vm("/tmp/file")
+        assert (out / "file").exists()
+        (out / "file").unlink()
+        machine.succeed("rm /tmp/file")
+
+    with subtest("wait_for_file"):
+        machine.succeed("(sleep 5 && echo hello > /tmp/file) &")
+        machine.wait_for_file("/tmp/file")
+        machine.succeed("rm /tmp/file")
+
+with subtest("wait_for_file"):
+    with subtest("success"):
+        machine.succeed("(sleep 5 && echo hello > /tmp/file) >&2 &")
+        machine.wait_for_file("/tmp/file")
+        machine.succeed("rm /tmp/file")
+
+    with subtest("failure"), no_sleep(), must_raise("action timed out"):
+        machine.wait_for_file("/will/never/exist", timeout=10)
diff --git a/nixos/tests/nixos-test-driver/low_level.py b/nixos/tests/nixos-test-driver/low_level.py
new file mode 100644
index 000000000000..f05d08e67736
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/low_level.py
@@ -0,0 +1,41 @@
+from test_driver.machine import retry
+
+with subtest("retry"):
+    # Should not throw, because we are saving it in the last go.
+    with must_raise("action timed out"), no_sleep():
+        retry(lambda x: False)
+    with no_sleep():
+        retry(lambda x: x)
+
+with subtest("low-level commands"):
+    with subtest("execute"):
+        assert machine.execute("true") == (0, "")
+        assert machine.execute("false", check_return=False) == (-1, "")
+
+    with subtest("succeed"):
+        r = machine.succeed("echo hello")
+        assert r == "hello\n"
+        machine.wait_until_succeeds("true")
+        with must_raise("command `false` failed"):
+            machine.succeed("false")
+    with subtest("fail"):
+        machine.fail("false")
+        machine.wait_until_fails("false")
+        with must_raise("command `true` unexpectedly succeeded"):
+            machine.fail("true")
+
+    assert machine.is_up()
+    machine.sleep(2)
+
+# Not sure where this should go - we explicitly need OCR off so it can't go in
+# the OCR test.:
+with must_raise("OCR requested but enableOCR is false"):
+    machine.wait_for_text("foobar")
+
+with subtest("send_monitor_command"):
+    r = machine.send_monitor_command("help")
+
+    # for both of these to succeed we need to grab >10kb of data,
+    # which ensures chunking is working as expected
+    assert "balloon" in r  # The first output
+    assert "(qemu)" in r  # The last output
diff --git a/nixos/tests/nixos-test-driver/machines.nix b/nixos/tests/nixos-test-driver/machines.nix
new file mode 100644
index 000000000000..426cfdd5427f
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/machines.nix
@@ -0,0 +1,22 @@
+rec {
+  basic = { ... }: {
+    imports = [ ../../modules/profiles/minimal.nix ];
+  };
+  tty = { ... }: {
+    services.getty.autologinUser = "root";
+  };
+  server = { pkgs, ... }: {
+    environment.systemPackages = [ pkgs.python3 ];
+    networking.firewall.allowedTCPPorts = [ 8080 ];
+  };
+  client = { pkgs, ... }: {
+    environment.systemPackages = [ pkgs.curl ];
+  };
+  x11 = { pkgs, ... }: {
+    imports = [
+      ../common/x11.nix
+      ../common/user-account.nix
+      ../common/auto.nix
+    ];
+  };
+}
diff --git a/nixos/tests/nixos-test-driver/networking.py b/nixos/tests/nixos-test-driver/networking.py
new file mode 100644
index 000000000000..2d372a9c4f30
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/networking.py
@@ -0,0 +1,24 @@
+from urllib.request import urlopen
+
+client.wait_for_unit("multi-user.target")
+server.wait_for_unit("multi-user.target")
+
+server.succeed("echo Hello > file")
+server.succeed("python -m http.server 8080 >&2 &")
+server.wait_for_open_port(8080)
+
+with subtest("simple"):
+    client.wait_until_succeeds("curl http://server:8080/file | grep Hello")
+
+with subtest("block"):
+    server.block()
+    client.fail("curl --max-time 5 http://server:8080/file")
+
+with subtest("unblock"):
+    server.unblock()
+    client.succeed("curl http://server:8080/file")
+
+with subtest("forward_port"):
+    server.forward_port(8888, 8080)
+    response = urlopen("http://localhost:8888/file").read()
+    assert response == b"Hello\n", f"unexpected response {response}"
diff --git a/nixos/tests/nixos-test-driver/ocr.py b/nixos/tests/nixos-test-driver/ocr.py
new file mode 100644
index 000000000000..7aa48ee6b41e
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/ocr.py
@@ -0,0 +1,4 @@
+machine.wait_for_x()
+machine.succeed("xterm >&2 &")
+machine.wait_for_text("root@", timeout=10)
+# assert "root@" in machine.get_screen_text_variants()
diff --git a/nixos/tests/nixos-test-driver/polling_condition.py b/nixos/tests/nixos-test-driver/polling_condition.py
new file mode 100644
index 000000000000..7ac83a0d9de3
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/polling_condition.py
@@ -0,0 +1,58 @@
+with subtest("polling_condition"):
+
+    with subtest("Failures"):
+
+        @polling_condition
+        def polling_condition_always_false():
+            return False
+
+        @polling_condition
+        def polling_condition_raises():
+            machine.succeed("false")
+
+        for condition in [polling_condition_always_false, polling_condition_raises]:
+            with must_raise(
+                f"Polling condition failed: {condition.condition.description}"
+            ):
+                with condition:
+                    machine.succeed("true")
+
+    with subtest("Successes"):
+
+        @polling_condition
+        def polling_condition_simple():
+            machine.succeed("true")
+
+        @polling_condition
+        def polling_condition_always_true():
+            return True
+
+        genericDescription = "This is a description"
+
+        @polling_condition(description=genericDescription)
+        def polling_condition_explicit_description():
+            pass
+
+        @polling_condition
+        def polling_condition_docstring_description():
+            "This is a description"
+            pass
+
+        assert (
+            polling_condition_explicit_description.condition.description
+            == genericDescription
+        )
+
+        assert (
+            polling_condition_docstring_description.condition.description
+            == genericDescription
+        )
+
+        for condition in [
+            polling_condition_simple,
+            polling_condition_always_true,
+            polling_condition_explicit_description,
+            polling_condition_docstring_description,
+        ]:
+            with condition:
+                machine.succeed("true")
diff --git a/nixos/tests/nixos-test-driver/power.py b/nixos/tests/nixos-test-driver/power.py
new file mode 100644
index 000000000000..e2bdcf784a15
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/power.py
@@ -0,0 +1,11 @@
+with subtest("power off related"):
+    for method in [machine.shutdown, machine.crash]:
+        with subtest(method.__name__):
+            machine.wait_for_unit("multi-user.target")
+            method()
+            machine.wait_for_shutdown()
+            assert not machine.booted
+            # No-op, but shouldn't throw an error:
+            method()
+            join_all()
+            # Re-start the machine:
diff --git a/nixos/tests/nixos-test-driver/systemd.py b/nixos/tests/nixos-test-driver/systemd.py
new file mode 100644
index 000000000000..4178a7855072
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/systemd.py
@@ -0,0 +1,6 @@
+machine.wait_for_unit("multi-user.target")
+
+with subtest("require_unit_state"):
+    machine.require_unit_state("multi-user.target", "active")
+    with must_raise("to to be in state 'borked'"):
+        machine.require_unit_state("multi-user.target", "borked")
diff --git a/nixos/tests/nixos-test-driver/tty.py b/nixos/tests/nixos-test-driver/tty.py
new file mode 100644
index 000000000000..5b64ababf1e1
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/tty.py
@@ -0,0 +1,26 @@
+import string
+import re
+
+test_string = "".join(c for c in string.printable if c not in string.whitespace)
+
+with subtest("wait_until_tty_matches"):
+    with subtest("success"):
+        machine.wait_until_tty_matches(1, "root@")
+
+    with subtest("failure"), no_sleep(), must_raise("action timed out"):
+        machine.wait_until_tty_matches(1, "asdfasdf", timeout=10)
+
+with subtest("send_chars"):
+    machine.send_chars("cat\n")
+    machine.sleep(2)
+    machine.send_chars(test_string + "\n")
+    machine.wait_until_tty_matches(1, re.escape(test_string), timeout=10)
+    machine.send_key("ctrl-d")
+
+with subtest("wait_for_console_text"):
+    with subtest("failure"), no_sleep(), must_raise("action timed out"):
+        machine.wait_for_console_text("foobar", timeout=10)
+
+#     with subtest("success"):
+#         machine.send_chars("sleep 10; echo foobar | systemd-cat\n")
+#         machine.wait_for_console_text("foobar")
diff --git a/nixos/tests/nixos-test-driver/x11.py b/nixos/tests/nixos-test-driver/x11.py
new file mode 100644
index 000000000000..4eb52b16576f
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/x11.py
@@ -0,0 +1,25 @@
+out = Path(os.environ.get("out", "."))
+
+with subtest("wait_for_x"):
+    machine.wait_for_x()
+    machine.sleep(3)
+
+
+with subtest("wait_for_window"):
+    with subtest("failure"), no_sleep(), must_raise("action timed out"):
+        machine.wait_for_window("foobar", timeout=10)
+
+    with subtest("success"):
+        machine.succeed("xterm >&2 &")
+        machine.sleep(3)
+        machine.wait_for_window("xterm")
+
+with subtest("get_window_names"):
+    assert "xterm" in machine.get_window_names()
+
+
+with subtest("screenshot"):
+    machine.screenshot("foo")
+    assert (out / "foo.png").exists()
+    machine.screenshot("/tmp/bar.png")
+    assert Path("/tmp/bar.png").exists()
