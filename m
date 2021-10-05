From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/79] nixos-nspawn: misc improvements & cleanups
Date: Tue, 05 Oct 2021 19:46:48 +0000
Message-ID: <140669.patch.107d4caa050f@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/107d4caa050f034ec698877a078db6059a8462f7
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enhances the test-coverage of the script significantly and also
adds fixes for a few existing problems such as

* missing call-traces
* a spurious error when invoking the command without arguments

and cleans the code up a bit.
---
 nixos/tests/containers-next-imperative.nix    | 82 +++++++++++++---
 .../nixos-nspawn/eval-container.nix           | 18 +++-
 .../nixos-nspawn/nixos-nspawn.py              | 98 ++++++++++++-------
 3 files changed, 147 insertions(+), 51 deletions(-)

diff --git a/nixos/tests/containers-next-imperative.nix b/nixos/tests/containers-next-imperative.nix
index 0387ab76acec..558f596ec3b7 100644
--- a/nixos/tests/containers-next-imperative.nix
+++ b/nixos/tests/containers-next-imperative.nix
@@ -32,6 +32,9 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     in {
       imperative_and_declarative = { pkgs, ... }: {
         imports = [ base ];
+        nixos.containers.instances.bar = {
+          config.environment.systemPackages = [ pkgs.hello ];
+        };
       };
       only_imperative = { pkgs, ... }: {
         imports = [ base ];
@@ -41,22 +44,77 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
   testScript = ''
     start_all()
 
+    def create_container(vm):
+        print(vm.succeed(
+          "nixos-nspawn create foo ${pkgs.writeText "foo.nix" ''
+            {
+              config.nixpkgs = "${../..}";
+              config.config = { pkgs, ... }:
+                { environment.systemPackages = [ pkgs.hello ]; };
+            }
+          ''}"
+        ))
+
     only_imperative.wait_for_unit("multi-user.target")
     imperative_and_declarative.wait_for_unit("multi-user.target")
     imperative_and_declarative.wait_for_unit("machines.target")
 
-    only_imperative.succeed("test -z \"$(nixos-nspawn list)\"")
-    print(only_imperative.succeed(
-      "nixos-nspawn create foo ${pkgs.writeText "foo.nix" ''
-        {
-          config.nixpkgs = "${../..}";
-          config.config = { pkgs, ... }:
-            { environment.systemPackages = [ pkgs.hello ]; };
-        }
-      ''}"
-    ))
-
-    only_imperative.succeed("test 1 = \"$(nixos-nspawn list --json | jq 'length')\"")
+    with subtest("Interactions with nixos-nspawn"):
+        only_imperative.succeed("test -z \"$(nixos-nspawn list)\"")
+        create_container(only_imperative)
+
+        only_imperative.succeed("test 1 = \"$(nixos-nspawn list --json | jq 'length')\"")
+
+        only_imperative.succeed("test 1 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
+        # `nixos-nspawn` must not throw an error if nothing is specified.
+        only_imperative.succeed("nixos-nspawn")
+
+        imperative_and_declarative.succeed("test -z \"$(nixos-nspawn list --imperative)\"")
+        imperative_and_declarative.fail("nixos-nspawn list-generations bar")
+        create_container(imperative_and_declarative)
+        imperative_and_declarative.succeed("test 2 = \"$(nixos-nspawn list --json | jq 'length')\"")
+        imperative_and_declarative.succeed("test 1 = \"$(nixos-nspawn list --imperative --json | jq 'length')\"")
+
+    with subtest("Backtraces / error handling"):
+        out = only_imperative.fail(
+            "nixos-nspawn --show-trace create bar ${pkgs.writeText "bar.nix" ''
+              {
+                config.sharedNix = false;
+                config.nixpkgs = "${../..}";
+                config.config = { pkgs, ... }: {};
+              }
+            ''} 2>&1"
+        )
+
+        # expect python backtrace
+        assert 'File "/run/current-system/sw/bin/nixos-nspawn"' in out
+        # expect nix backtrace
+        assert 'Output from nix-env: error: while evaluating' in out
+        # expect actual error
+        assert "Experimental `sharedNix'-feature isn't supported for imperative containers!" in out
+
+    with subtest("Update / Rollback"):
+        only_imperative.succeed("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
+        only_imperative.succeed(
+            "nixos-nspawn update foo --config ${pkgs.writeText "foo2.nix" ''
+              {
+                config.nixpkgs = "${../..}";
+                config.config = { pkgs, ... }: {};
+              }
+            ''}"
+        )
+
+        profile_actual = only_imperative.succeed(
+            "readlink -f /nix/var/nix/profiles/per-nspawn/foo/system/bin/switch-to-configuration"
+        ).strip()
+
+        only_imperative.succeed(
+            f"nsenter -t $(machinectl show foo --property Leader --value) -m -u -U -i -n -p -- {profile_actual} test"
+        )
+
+        only_imperative.fail(
+            "systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'"
+        )
 
     only_imperative.shutdown()
     imperative_and_declarative.shutdown()
diff --git a/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
index f4a9ae1fa467..5e2779cee427 100644
--- a/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
+++ b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
@@ -19,6 +19,17 @@ let
           {
             config.boot.isContainer = true;
             nixpkgs = lib.mkDefault nixpkgs;
+            # FIXME get rid of this hack!
+            # On a test-system I experienced that this service was hanging for no reason.
+            # After a config-activation in ExecReload which affected larger parts of the OS in the
+            # container, `nixops` waited until the timeout was reached. However, the networkd
+            # was routable and the `host0` interface reached the state `configured`. Hence I'd guess
+            # that this is a networkd bug that requires investigation. Until then, I'll leave
+            # this as-is.
+            config.systemd.services.systemd-networkd-wait-online.serviceConfig.ExecStart = lib.mkForce [
+              ""
+              "/run/current-system/sw/bin/true"
+            ];
             config.networking = {
               useHostResolvConf = false;
               useDHCP = false;
@@ -57,22 +68,21 @@ let
   };
   pkgs = import nixpkgs' { };
 
-  # FIXME deepSeq
-  assertions = x: with lib;
+  assertions = with lib;
     let
       failed =  filter
         (x: !x.assertion)
         dummy.config.assertions;
     in
       if failed == [] then
-        x
+        null
       else throw ''
         Failed assertions:
 
         ${concatMapStringsSep "\n" (x: "* ${x.message}") failed}
       '';
 in
-  assertions (pkgs.buildEnv {
+  builtins.deepSeq assertions (pkgs.buildEnv {
     name = "final";
     paths = [
       container.system
diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
index bb063b603b89..19ecf63ec8d5 100755
--- a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
+++ b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
@@ -3,9 +3,6 @@
 
 # TODO
 # * support for extra-options
-# * refactoring
-# * tests
-# * polkit
 # * activation
 
 from argparse import ArgumentParser
@@ -16,6 +13,7 @@ from os import chmod, getenv, makedirs, path, remove, sync
 from shutil import rmtree
 from subprocess import Popen, PIPE, STDOUT
 from sys import exc_info
+from traceback import print_tb
 
 import logging
 import re
@@ -174,9 +172,6 @@ class Container:
         ], log_raw=True)
 
     def remove(self):
-        if not self.is_imperative():
-            raise Exception(f"Cannot remove non-declarative container {self.name}!")
-
         logging.info(f"Removing {self.name}...")
         run(["machinectl", "poweroff", self.name], must_succeed=False)
 
@@ -191,7 +186,7 @@ class Container:
         logging.info(f"Removing state-directory in /var/lib/machines/{self.name}")
         rmtree(f"/var/lib/machines/{self.name}", ignore_errors=True)
 
-    def build_nixos_config(self, nix_expr, update=False):
+    def build_nixos_config(self, nix_expr, update=False, show_trace=False):
         if not update:
             try:
                 profile_dir = setup_nixprofile(self.name)
@@ -203,23 +198,27 @@ class Container:
             profile_dir = f"{PROFILE_BASE}/{self.name}"
 
         eval_code = getenv('NIXOS_NSPAWN_EVAL', '@eval@')
-        run([
+        trace_arg = None if not show_trace else "--show-trace"
+        args = [
             "nix-env", "-p", f"{profile_dir}/system", "--arg", "config", nix_expr,
             "-f", eval_code, "--set", "--arg", "nixpkgs", "<nixpkgs>"
-        ])
+        ]
+        if trace_arg is not None:
+            args.append(trace_arg)
+        run(args)
 
         return path.realpath(f"{profile_dir}/system")
 
-    def install_container(self, nix_expr, update=False):
+    def install_container(self, nix_expr, update=False, show_trace=False):
         if not self.pending and not update:
             raise Exception(f"Container {self.name} already exists!")
 
-        path = self.build_nixos_config(nix_expr, update)
+        path = self.build_nixos_config(nix_expr, update, show_trace)
 
         with open(f"{path}/data") as f:
             data = loads(f.read())
 
-        makedirs("/etc/systemd/nspawn")
+        makedirs("/etc/systemd/nspawn", exist_ok=True)
 
         zone = "" if data['zone'] is None else f"Zone={data['zone']}"
         ephemeral = "" if not data['ephemeral'] else "Ephemeral=true"
@@ -260,7 +259,8 @@ PrivateUsersChown=yes
 
         logging.info(f"Creating state-directory {self.name}")
         makedirs(f"/var/lib/machines/{self.name}/etc", exist_ok=True)
-        open(f"/var/lib/machines/{self.name}/etc/os-release", 'w').close()
+        if not update:
+            open(f"/var/lib/machines/{self.name}/etc/os-release", 'w').close()
 
         self.pending = False
         logging.info(f"Booting new container {self.name}")
@@ -298,9 +298,24 @@ PrivateUsersChown=yes
         self.network = extract('Network', parser)
 
 
+def create_container(name, expect_imperative=False, pending=False):
+    container = Container(
+        f"/etc/systemd/nspawn/{name}.nspawn",
+        pending=pending
+    )
+
+    if expect_imperative and not container.is_imperative():
+        raise Exception("Cannot use declarative containers for this operation!")
+
+    return container
+
+
 def op_create(args):
     new_name = args.name
-    Container(f"/etc/systemd/nspawn/{new_name}.nspawn", pending=True).install_container(args.config)
+    create_container(new_name, pending=True).install_container(
+        args.config,
+        show_trace=args.show_trace
+    )
 
 
 def op_list(args):
@@ -320,17 +335,16 @@ def op_list(args):
 def op_update(args):
     name = args.name
     cfg = args.config
-    container = Container(f"/etc/systemd/nspawn/{name}.nspawn")
 
-    if not container.is_imperative():
-        raise Exception("Cannot update declarative containers!")
-
-    container.install_container(cfg, update=True)
+    create_container(
+        name,
+        expect_imperative=True
+    ).install_container(cfg, update=True, show_trace=args.show_trace)
 
 
 def op_remove(args):
     try:
-        Container(f'/etc/systemd/nspawn/{args.name}.nspawn').remove()
+        create_container(args.name, expect_imperative=True).remove()
     except Exception as e:
         profile = f"{PROFILE_BASE}/{args.name}"
         if path.exists(profile):
@@ -341,23 +355,11 @@ def op_remove(args):
 
 
 def op_list_gens(args):
-    name = args.name
-    container = Container(f"/etc/systemd/nspawn/{name}.nspawn")
-
-    if not container.is_imperative():
-        raise Exception("Cannot update declarative containers!")
-
-    container.list_generations()
+    create_container(args.name, expect_imperative=True).list_generations()
 
 
 def op_rollback(args):
-    name = args.name
-    container = Container(f"/etc/systemd/nspawn/{name}.nspawn")
-
-    if not container.is_imperative():
-        raise Exception("Cannot update declarative containers!")
-
-    container.rollback()
+    create_container(args.name, expect_imperative=True).rollback()
 
 
 if __name__ == '__main__':
@@ -365,26 +367,49 @@ if __name__ == '__main__':
         level=logging.INFO,
         format='%(asctime)s %(levelname)-8s %(message)s'
     )
+
     parser = ArgumentParser()
+    parser.add_argument('--show-trace', action='store_true')
     cmd = parser.add_subparsers(dest='subcmd')
+
+    # Options to `create` a new imperative container. Apart from the name,
+    # a config-file is accepted that's mostly equivalent to how declarative
+    # containers are built.
     create = cmd.add_parser('create')
     create.add_argument('name', help='Name of the container')
     create.add_argument('config', help='Configuration file for the container')
+
+    # Options to `list` all containers (either pretty-printed or as json).
     list = cmd.add_parser('list')
     list.add_argument('--declarative', action='store_true')
     list.add_argument('--imperative', action='store_true')
     list.add_argument('--json', action='store_true')
+
+    # Options to `remove` a single, imperative container.
     rm = cmd.add_parser('remove')
     rm.add_argument('name', help='Name of the container')
+
+    # Options to `update` an imperative container by re-applying a Nix
+    # expression (as used by `create`) to it.
     update = cmd.add_parser('update')
     update.add_argument('name', help='Name of the container')
     update.add_argument('--config', help='Configuration file to use to update the container')
+
+    # Wrapper for `nix-env --list-generations` on an imperative container.
     list_gens = cmd.add_parser('list-generations')
     list_gens.add_argument('name', help='Name of the container')
+
+    # Wrapper for `nix-env --rollback` on an imperative container.
     rollback = cmd.add_parser('rollback')
     rollback.add_argument('name', help='Name of the container')
 
     args = parser.parse_args()
+    dst = args.subcmd
+    if not args.subcmd:
+        dst = "list"
+        args.imperative = True
+        args.declarative = True
+        args.json = False
 
     cmds = {
         'create': op_create,
@@ -396,9 +421,12 @@ if __name__ == '__main__':
     }
 
     try:
-        cmds[args.subcmd](args)
+        cmds[dst](args)
     except:
         info = exc_info()
         message = f"Unrecoverable error occurred: {info[0].__name__}({info[1]})"
         logging.error(message)
+        if args.show_trace:
+            print('Calltrace:')
+            print(print_tb(info[2]))
         exit(1)
