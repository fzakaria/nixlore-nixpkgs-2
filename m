From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/79] nixos-nspawn: init
Date: Tue, 05 Oct 2021 19:46:42 +0000
Message-ID: <140669.patch.7423d9af0780@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/7423d9af0780f2dc0cd952296c1ea51e8cf742c2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a first draft for imperative containers - basically a
replacement for `nixos-container` - based on Python. It's still missing
a few features, but is actually a working POC with the following
key-differences:

* Rather than Perl, Python is used now. While the choice of a language
  is always debatable, I'm pretty convinced that Python is easier to
  access than Perl and a lot more people are willing to write Python
  code (that's for instance the reason why the test-driver was
  eventually ported to Python).

* Similar to `extra-container`[1], this also contains way more features
  than the stock `nixos-container` implementation. This is because we
  basically provide all options from `nixos.containers` and evaluate
  them after that. The additional configs (such as
  `activation`/`network`/etc) are rendered into JSON and can be read by
  the script to imperatively create `.nspawn` & `.network` units.

[1] https://github.com/erikarvstedt/extra-container
---
 .../virtualization/nixos-nspawn/default.nix   |  41 ++
 .../nixos-nspawn/eval-container.nix           |  82 ++++
 .../nixos-nspawn/nixos-nspawn.py              | 402 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 527 insertions(+)
 create mode 100644 pkgs/tools/virtualization/nixos-nspawn/default.nix
 create mode 100644 pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
 create mode 100755 pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py

diff --git a/pkgs/tools/virtualization/nixos-nspawn/default.nix b/pkgs/tools/virtualization/nixos-nspawn/default.nix
new file mode 100644
index 000000000000..2879f4c27856
--- /dev/null
+++ b/pkgs/tools/virtualization/nixos-nspawn/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, lib, python3 }:
+
+stdenv.mkDerivation rec {
+  name = "nixos-nspawn";
+  src = lib.cleanSourceWith {
+    src = ./.;
+    filter = path: type:
+      type == "regular" && ! (lib.hasSuffix "default.nix" path);
+  };
+
+  buildInputs = [ python3 python3.pkgs.wrapPython ];
+
+  postPatch = ''
+    sed -i -e '1,2d' ./nixos-nspawn.py
+    sed -i -e '1s;^;#!${python3}/bin/python3;' ./nixos-nspawn.py
+
+    substituteInPlace ./nixos-nspawn.py \
+      --replace "@eval@" "${./eval-container.nix}"
+  '';
+
+  dontBuild = true;
+
+  doCheck = true;
+  checkInputs = [ python3.pkgs.flake8 ];
+  checkPhase = ''
+    flake8 ./nixos-nspawn.py --max-line-length 130 \
+      --ignore E722,W503
+  '';
+
+  installPhase = ''
+    buildPythonPath "${python3.pkgs.rich}"
+    install -Dm0755 ./nixos-nspawn.py $out/bin/nixos-nspawn
+    patchPythonScript $out/bin/nixos-nspawn
+  '';
+
+  shellHook = ''
+    export NIXOS_NSPAWN_EVAL="${toString ./eval-container.nix}"
+  '';
+
+  meta.maintainers = with lib.maintainers; [ ma27 ];
+}
diff --git a/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
new file mode 100644
index 000000000000..f4a9ae1fa467
--- /dev/null
+++ b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
@@ -0,0 +1,82 @@
+{ config, nixpkgs }:
+
+let
+  lib = import (nixpkgs + "/lib");
+  module = import (nixpkgs + "/nixos/modules/virtualisation/containers-next.nix");
+  neededOptions = (module {
+    pkgs = null;
+    config = null;
+    lib = import (nixpkgs + "/lib");
+  }).options.nixos.containers;
+
+  dummy = (import (nixpkgs + "/lib")).evalModules {
+    modules = [
+      (nixpkgs + "/nixos/modules/misc/assertions.nix")
+      { options = builtins.removeAttrs neededOptions [ "rendered" ]; }
+      {
+        instances.imperative = lib.mkMerge [
+          config
+          {
+            config.boot.isContainer = true;
+            nixpkgs = lib.mkDefault nixpkgs;
+            config.networking = {
+              useHostResolvConf = false;
+              useDHCP = false;
+              useNetworkd = true;
+            };
+            config.systemd.network.networks."20-host0" = {
+              matchConfig = {
+                Virtualization = "container";
+                Name = "host0";
+              };
+              linkConfig.RequiredForOnline = "no";
+              dhcpConfig.UseTimezone = "yes";
+              networkConfig = {
+                DHCP = "yes";
+                LLDP = "yes";
+                EmitLLDP = "customer-bridge";
+                LinkLocalAddressing = lib.mkDefault "ipv6";
+              };
+            };
+          }
+        ];
+      }
+      ({ config, ... }: {
+        assertions = [
+          { assertion = config.instances.imperative.sharedNix;
+            message = "Experimental `sharedNix'-feature isn't supported for imperative containers!";
+          }
+        ];
+      })
+    ];
+  };
+
+  nixpkgs' = dummy.config.instances.imperative.nixpkgs;
+  container = import (nixpkgs' + "/nixos") {
+    configuration.imports = dummy.config.instances.imperative.config;
+  };
+  pkgs = import nixpkgs' { };
+
+  # FIXME deepSeq
+  assertions = x: with lib;
+    let
+      failed =  filter
+        (x: !x.assertion)
+        dummy.config.assertions;
+    in
+      if failed == [] then
+        x
+      else throw ''
+        Failed assertions:
+
+        ${concatMapStringsSep "\n" (x: "* ${x.message}") failed}
+      '';
+in
+  assertions (pkgs.buildEnv {
+    name = "final";
+    paths = [
+      container.system
+      (pkgs.writeTextDir "data"
+        (builtins.toJSON (builtins.removeAttrs (dummy.config.instances.imperative) [ "config" ])))
+    ];
+  })
diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
new file mode 100755
index 000000000000..ff1020cd9a01
--- /dev/null
+++ b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
@@ -0,0 +1,402 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p python3 -i python3 python3Packages.rich
+
+# TODO
+# * support for extra-options
+# * refactoring
+# * tests
+# * polkit
+# * activation
+
+from argparse import ArgumentParser
+from configparser import ConfigParser, Interpolation
+from glob import glob
+from json import dumps, loads
+from os import chmod, getenv, makedirs, path, remove, sync
+from shutil import rmtree
+from subprocess import Popen, PIPE, STDOUT
+from sys import exc_info
+
+import logging
+import re
+import rich
+
+# Needed to stop waiting for log output from subprocesses. If a byte-str
+# that is empty is returned from there, it implies that the command has
+# finished.
+POPEN_END_DELIM = b''
+
+# Directory where the config-profiles for the containers will be stored.
+PROFILE_BASE = '/nix/var/nix/profiles/per-nspawn'
+
+
+def run(args, must_succeed=True, return_stdout=False, log_raw=False):
+    proc = Popen(args, stdout=PIPE, stderr=STDOUT)
+    exit_code = proc.wait()
+    if return_stdout:
+        ret = str(proc.stdout.read().strip(), 'utf-8')
+    else:
+        ret = None
+        for line in iter(proc.stdout.readline, POPEN_END_DELIM):
+            if log_raw:
+                print(str(line, 'utf-8').rstrip())
+            else:
+                logging.info(f"Output from {args[0]}: {str(line, 'utf-8').rstrip()}")
+
+    if exit_code != 0 and must_succeed:
+        raise Exception(
+            f"Command `{' '.join(args)}` failed with exit code "
+            + str(exit_code) + "!"
+        )
+
+    return (ret, exit_code)
+
+
+def setup_nixprofile(name):
+    makedirs(f"{PROFILE_BASE}/{name}")
+    chmod(PROFILE_BASE, 0o755)
+
+    return f"{PROFILE_BASE}/{name}"
+
+
+class MyConfigParser(ConfigParser):
+    def _join_multiline_values(self):
+        pass
+
+
+class SystemdSettings(dict):
+    def __setitem__(self, key, value):
+        if key in self:
+            existing = self[key]
+            if type(existing) != list:
+                existing = [existing, value]
+            else:
+                existing.append(value)
+            super(SystemdSettings, self).__setitem__(key, existing)
+        else:
+            super(SystemdSettings, self).__setitem__(key, value)
+
+
+class Container:
+    def __init__(self, pathname, pending=False):
+        if not path.exists(pathname) and not pending:
+            raise Exception(f"nspawn unit {pathname} doesn't exist!")
+
+        self.name = path.basename(pathname)[:-len('.nspawn')]
+        self.path = pathname
+
+        if not pending:
+            self.__build_config()
+
+        if pending and path.exists(pathname):
+            raise Exception(f"Container {self.name} already exists!")
+
+        self.pending = pending
+        self.version = None
+
+    def should_rendered(self, args):
+        if args.imperative == args.declarative:
+            return True
+
+        return ((args.imperative and self.is_imperative())
+                or (args.declarative and not self.is_imperative()))
+
+    def is_imperative(self):
+        if 'X-Imperative' in self.exec:
+            return self.exec['X-Imperative'][0] == '1'
+        return False
+
+    def render(self):
+        kind = self.type()
+        out = f"[bold]{self.name}[/bold] "
+        out += f"([bold cyan]{self.__machinectl_property('State', 'powered off')}[/bold cyan], "
+        out += f"[dim]{kind}[/dim])\n"
+        out += f"  File: {self.path}\n"
+        out += f"  OS:   [green]{self.os_version()}[/green]\n"
+
+        return out
+
+    def os_version(self):
+        if self.version is not None:
+            return self.version
+
+        filepath = self.__machinectl_property('RootDirectory', default=None)
+        if not filepath:
+            return '<unknown>'
+
+        os_release = f"{filepath}/etc/static/os-release"
+        data = {}
+        with open(os_release) as f:
+            ptrn = re.compile("^(?P<prop>[^=]+)=\"?(?P<value>[^\"]+)\"?$")
+            for line in f:
+                if line.startswith('#'):
+                    continue
+                match = ptrn.match(line)
+                if not match:
+                    continue
+                data[match.group('prop')] = match.group('value').strip()
+
+        if data == {}:
+            return '<unknown>'
+
+        self.version = f"{data['NAME']} {data['VERSION']}"
+
+        return self.version
+
+    def dump(self):
+        return {
+            'kind': self.type(),
+            'state': self.machinectl_property('State', 'powered off'),
+            'name': self.name,
+            'file': self.path,
+            'os': self.version()
+        }
+
+    def type(self):
+        return 'imperative' if self.is_imperative() else 'declarative'
+
+    def list_generations(self):
+        profile_dir = f"{PROFILE_BASE}/{self.name}"
+        run([
+            "nix-env",
+            "-p",
+            f"{profile_dir}/system",
+            "--list-generations"
+        ], log_raw=True)
+
+    def rollback(self):
+        profile_dir = f"{PROFILE_BASE}/{self.name}"
+        run([
+            "nix-env",
+            "-p",
+            f"{profile_dir}/system",
+            "--rollback"
+        ], log_raw=True)
+
+    def remove(self):
+        if not self.is_imperative():
+            raise Exception(f"Cannot remove non-declarative container {self.name}!")
+
+        logging.info(f"Removing {self.name}...")
+        run(["machinectl", "poweroff", self.name], must_succeed=False)
+
+        logging.info(f"Removing nspawn unit {self.path}")
+        try:
+            remove(self.path)
+        except FileNotFoundError:
+            logging.warn(f"{self.path} doesn't exist! Continuing with cleanup anyways")
+
+        rmtree(f"{PROFILE_BASE}/{self.name}", ignore_errors=True)
+
+        logging.info(f"Removing state-directory in /var/lib/machines/{self.name}")
+        rmtree(f"/var/lib/machines/{self.name}", ignore_errors=True)
+
+    def build_nixos_config(self, nix_expr, update=False):
+        if not update:
+            try:
+                profile_dir = setup_nixprofile(self.name)
+            except FileExistsError:
+                raise Exception(
+                    f"Profile for {self.name} already exists! Perhaps some dirty state? Try removing with `remove'."
+                )
+        else:
+            profile_dir = f"{PROFILE_BASE}/{self.name}"
+
+        eval_code = getenv('NIXOS_NSPAWN_EVAL', '@eval@')
+        run([
+            "nix-env", "-p", f"{profile_dir}/system", "--arg", "config", nix_expr,
+            "-f", eval_code, "--set", "--arg", "nixpkgs", "<nixpkgs>"
+        ])
+
+        return path.realpath(f"{profile_dir}/system")
+
+    def install_container(self, nix_expr, update=False):
+        if not self.pending and not update:
+            raise Exception(f"Container {self.name} already exists!")
+
+        path = self.build_nixos_config(nix_expr, update)
+
+        with open(f"{path}/data") as f:
+            data = loads(f.read())
+
+        zone = "" if data['zone'] is None else f"Zone={data['zone']}"
+        ephemeral = "" if not data['ephemeral'] else "Ephemeral=true"
+        link_journal = "" if ephemeral != "" else "LinkJournal=guest"
+        port_text = ""
+        for p in data['forwardPorts']:
+            port_text += f"Port={p}\n"
+
+        if data['network'] is not None:
+            network_file = f'/etc/systemd/network/20-ve-{self.name}'
+            with open(network_file, 'w+') as f:
+                f.write(f"""
+[Match]
+Driver=veth
+Name=ve-{self.name}
+[Network]
+""")
+
+        with open(self.path, 'w+') as f:
+            f.write(f"""
+[Exec]
+Boot=false
+Parameters={path}/init
+PrivateUsers=yes
+X-ActivationStrategy={data['activation']['strategy']}
+X-Imperative=1
+{ephemeral}
+{link_journal}
+[Files]
+BindReadOnly=/nix/store
+BindReadOnly=/nix/var/nix/db
+BindReadOnly=/nix/var/nix/daemon-socket
+PrivateUsersChown=yes
+[Network]
+{zone}
+{port_text}
+""")
+
+        logging.info(f"Creating state-directory {self.name}")
+        makedirs(f"/var/lib/machines/{self.name}/etc", exist_ok=True)
+        open(f"/var/lib/machines/{self.name}/etc/os-release", 'w').close()
+
+        self.pending = False
+        logging.info(f"Booting new container {self.name}")
+        sync()
+        run(["machinectl", "start", self.name])
+
+    def __machinectl_property(self, prop, default='<unknown>'):
+        str_ret, exit = run(
+            ['machinectl', 'show', self.name, '--property', prop, '--value'],
+            must_succeed=False,
+            return_stdout=True
+        )
+
+        if exit != 0:
+            return default
+
+        return str_ret
+
+    def __build_config(self):
+        def extract(key, config):
+            if key in config:
+                return config[key]
+            return {}
+
+        parser = MyConfigParser(
+            dict_type=SystemdSettings,
+            strict=False,
+            interpolation=Interpolation()
+        )
+        parser.read(self.path)
+        parser.sections()
+
+        self.exec = extract('Exec', parser)
+        self.files = extract('Files', parser)
+        self.network = extract('Network', parser)
+
+
+def op_create(args):
+    new_name = args.name
+    Container(f"/etc/systemd/nspawn/{new_name}.nspawn", pending=True).install_container(args.config)
+
+
+def op_list(args):
+    result = []
+    for f in glob('/etc/systemd/nspawn/*.nspawn'):
+        container = Container(f)
+        if container.should_rendered(args):
+            if args.json:
+                result.append(container.dump())
+            else:
+                rich.print(container.render())
+
+    if args.json:
+        print(dumps(result))
+
+
+def op_update(args):
+    name = args.name
+    cfg = args.config
+    container = Container(f"/etc/systemd/nspawn/{name}.nspawn")
+
+    if not container.is_imperative():
+        raise Exception("Cannot update declarative containers!")
+
+    container.install_container(cfg, update=True)
+
+
+def op_remove(args):
+    try:
+        Container(f'/etc/systemd/nspawn/{args.name}.nspawn').remove()
+    except Exception as e:
+        profile = f"{PROFILE_BASE}/{args.name}"
+        if path.exists(profile):
+            logging.info(f"Removing leftover profile for {args.name}")
+            rmtree(profile, ignore_errors=True)
+        else:
+            raise e
+
+
+def op_list_gens(args):
+    name = args.name
+    container = Container(f"/etc/systemd/nspawn/{name}.nspawn")
+
+    if not container.is_imperative():
+        raise Exception("Cannot update declarative containers!")
+
+    container.list_generations()
+
+
+def op_rollback(args):
+    name = args.name
+    container = Container(f"/etc/systemd/nspawn/{name}.nspawn")
+
+    if not container.is_imperative():
+        raise Exception("Cannot update declarative containers!")
+
+    container.rollback()
+
+
+if __name__ == '__main__':
+    logging.basicConfig(
+        level=logging.INFO,
+        format='%(asctime)s %(levelname)-8s %(message)s'
+    )
+    parser = ArgumentParser()
+    cmd = parser.add_subparsers(dest='subcmd')
+    create = cmd.add_parser('create')
+    create.add_argument('name', help='Name of the container')
+    create.add_argument('config', help='Configuration file for the container')
+    list = cmd.add_parser('list')
+    list.add_argument('--declarative', action='store_true')
+    list.add_argument('--imperative', action='store_true')
+    list.add_argument('--json', action='store_true')
+    rm = cmd.add_parser('remove')
+    rm.add_argument('name', help='Name of the container')
+    update = cmd.add_parser('update')
+    update.add_argument('name', help='Name of the container')
+    update.add_argument('--config', help='Configuration file to use to update the container')
+    list_gens = cmd.add_parser('list-generations')
+    list_gens.add_argument('name', help='Name of the container')
+    rollback = cmd.add_parser('rollback')
+    rollback.add_argument('name', help='Name of the container')
+
+    args = parser.parse_args()
+
+    cmds = {
+        'create': op_create,
+        'list': op_list,
+        'remove': op_remove,
+        'update': op_update,
+        'list-generations': op_list_gens,
+        'rollback': op_rollback,
+    }
+
+    try:
+        cmds[args.subcmd](args)
+    except:
+        info = exc_info()
+        message = f"Unrecoverable error occurred: {info[0].__name__}({info[1]})"
+        logging.error(message)
+        exit(1)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fbf167988da..7429c13c2cc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33083,6 +33083,8 @@ with pkgs;
   nixos-icons = callPackage ../data/misc/nixos-artwork/icons.nix { };
   nixos-grub2-theme = callPackage ../data/misc/nixos-artwork/grub2-theme.nix { };
 
+  nixos-nspawn = callPackage ../tools/virtualization/nixos-nspawn { };
+
   nixos-container = callPackage ../tools/virtualization/nixos-container { };
 
   nixos-generators = callPackage ../tools/nix/nixos-generators { };
