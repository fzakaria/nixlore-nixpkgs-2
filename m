From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests: Add test for makeWrapper
Date: Mon, 21 Jun 2021 14:08:04 +0000
Message-ID: <127678.patch.dc5bec3e4547@nixpkgs.nixlore.dev>
In-Reply-To: <127678@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678/commits/dc5bec3e45470df792eab8c5923ea0809b8a17ab
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |   1 +
 nixos/tests/makeWrapper.nix | 116 ++++++++++++++++++++++++++++++++++++
 2 files changed, 117 insertions(+)
 create mode 100644 nixos/tests/makeWrapper.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e8c86394831d..3f59177c917f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -234,6 +234,7 @@ in
   magnetico = handleTest ./magnetico.nix {};
   mailcatcher = handleTest ./mailcatcher.nix {};
   mailhog = handleTest ./mailhog.nix {};
+  makeWrapper = handleTest ./makeWrapper.nix {};
   mariadb-galera-mariabackup = handleTest ./mysql/mariadb-galera-mariabackup.nix {};
   mariadb-galera-rsync = handleTest ./mysql/mariadb-galera-rsync.nix {};
   matomo = handleTest ./matomo.nix {};
diff --git a/nixos/tests/makeWrapper.nix b/nixos/tests/makeWrapper.nix
new file mode 100644
index 000000000000..211d69b6762f
--- /dev/null
+++ b/nixos/tests/makeWrapper.nix
@@ -0,0 +1,116 @@
+import ./make-test-python.nix ({ ... }: {
+  name = "makeWrapper";
+
+  machine = { pkgs, ... }: let
+    # Testfiles
+    foofile = pkgs.writeText "foofile" "foo";
+    barfile = pkgs.writeText "barfile" "bar";
+
+    # Wrapped binaries
+    wrappedArgv0 = pkgs.writeCBin "wrapped-argv0" ''
+      #include <stdio.h>
+
+      void main(int argc, char** argv) {
+        printf("argv0=%s", argv[0]);
+      }
+    '';
+    wrappedBinaryVar = pkgs.writeShellScript "wrapped-var" ''
+      echo "var=$VAR"
+    '';
+    wrappedBinaryArgs = pkgs.writeShellScript "wrapped-args" ''
+      echo "$@"
+    '';
+
+    mkWrapperBinary = { name, args, wrapped ? wrappedBinaryVar }: pkgs.runCommand name {
+      nativeBuildInputs = [ pkgs.makeWrapper ];
+    } ''
+      mkdir -p $out/bin
+      makeWrapper "${wrapped}" "$out/bin/${name}" ${pkgs.lib.escapeShellArgs args}
+    '';
+  in {
+    environment.systemPackages = [
+      (mkWrapperBinary { name = "test-argv0"; args = [ "--argv0" "foo" ]; wrapped = "${wrappedArgv0}/bin/wrapped-argv0"; })
+      (mkWrapperBinary { name = "test-set"; args = [ "--set" "VAR" "abc" ]; })
+      (mkWrapperBinary { name = "test-set-default"; args = [ "--set-default" "VAR" "abc" ]; })
+      (mkWrapperBinary { name = "test-unset"; args = [ "--unset" "VAR" ]; })
+      (mkWrapperBinary { name = "test-run"; args = [ "--run" "echo bar" ]; })
+      (mkWrapperBinary { name = "test-run-and-set"; args = [ "--run" "export VAR=foo" "--set" "VAR" "bar" ]; })
+      (mkWrapperBinary { name = "test-args"; args = [ "--add-flags" "abc" ]; wrapped = wrappedBinaryArgs; })
+      (mkWrapperBinary { name = "test-prefix"; args = [ "--prefix" "VAR" ":" "abc" ]; })
+      (mkWrapperBinary { name = "test-prefix-spaces"; args = [ "--prefix" "VAR" " : " "abc" ]; })
+      (mkWrapperBinary { name = "test-suffix"; args = [ "--suffix" "VAR" ":" "abc" ]; })
+      (mkWrapperBinary { name = "test-suffix-spaces"; args = [ "--suffix" "VAR" " : " "abc" ]; })
+      (mkWrapperBinary { name = "test-prefix-and-suffix"; args = [ "--prefix" "VAR" ":" "foo" "--suffix" "VAR" ":" "bar" ]; })
+      (mkWrapperBinary { name = "test-suffix-each"; args = [ "--suffix-each" "VAR" ":" "foo bar" ]; })
+      (mkWrapperBinary { name = "test-suffix-contents"; args = [ "--suffix-contents" "VAR" ":" "${foofile} ${barfile}" ]; })
+      (mkWrapperBinary { name = "test-prefix-contents"; args = [ "--prefix-contents" "VAR" ":" "${foofile} ${barfile}" ]; })
+    ];
+  };
+
+  testScript = /* python */ ''
+    def equals(cmd, to_expect):
+        machine.succeed(f'[ "$({cmd})" = \'{to_expect}\' ]')
+
+    with subtest('argv0'):
+        # --argv0 works
+        equals('test-argv0', 'argv0=foo')
+
+    with subtest('set/det-default/unset'):
+        # --set works
+        equals('test-set', 'var=abc')
+        # --set overwrites the variable
+        equals('VAR=foo test-set', 'var=abc')
+        # --set-default works
+        equals('test-set-default', 'var=abc')
+        # --set-default doesn't overwrite the variable
+        equals('VAR=foo test-set-default', 'var=foo')
+        # --unset works
+        equals('VAR=foo test-unset', 'var=')
+
+    with subtest('add-flags'):
+        # --add-flags works
+        equals('test-args', 'abc')
+        # given flags are appended
+        equals('test-args foo', 'abc foo')
+
+    with subtest('run'):
+        # --run works
+        equals('test-run', 'bar\nvar=')
+        # --run & --set works
+        equals('test-run-and-set', 'var=bar')
+
+    with subtest('prefix'):
+        # --prefix works
+        equals('VAR=foo test-prefix', 'var=abc:foo')
+        # sets variable if not set yet
+        equals('test-prefix', 'var=abc')
+        # adds the same variable multiple times
+        equals('VAR=abc test-prefix', 'var=abc:abc')
+        # test edge case with spaces in the separator
+        equals('VAR=foo test-prefix-spaces', 'var=abc : foo')
+        equals('test-prefix-spaces', 'var=abc')
+        equals('VAR=abc test-prefix-spaces', 'var=abc : abc')
+
+    with subtest('suffix'):
+        # --suffix works
+        equals('VAR=foo test-suffix', 'var=foo:abc')
+        # sets variable if not set yet
+        equals('test-suffix', 'var=abc')
+        # adds the same variable multiple times
+        equals('VAR=abc test-suffix', 'var=abc:abc')
+        # test edge case with spaces in the separator
+        equals('VAR=foo test-suffix-spaces', 'var=foo : abc')
+        equals('test-suffix-spaces', 'var=abc')
+        equals('VAR=abc test-suffix-spaces', 'var=abc : abc')
+        # --prefix in combination with --suffix
+        equals('VAR=abc test-prefix-and-suffix', 'var=foo:abc:bar')
+
+    with subtest('suffix-each/prefix-contents/suffix-contents'):
+        # --suffix-each works
+        equals('VAR=abc test-suffix-each', 'var=abc:foo:bar')
+        # --suffix-contents works
+        equals('VAR=abc test-suffix-contents', 'var=abc:foo:bar')
+        # --prefix-contents works
+        equals('VAR=abc test-prefix-contents', 'var=bar:foo:abc')
+  '';
+})
