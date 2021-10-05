From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/79] nixos-nspawn: implement activation & networking
Date: Tue, 05 Oct 2021 19:46:50 +0000
Message-ID: <140669.patch.ea7bd5a34a94@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/ea7bd5a34a94be58db2e19ae8cabdfab85b37ad6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However only in a simplified manner - my main intention was to write a
replacement for the `containers`-module and this was just a side-effect,
so further features should be implemented by the community.

Basically, `nixos-nspawn` update now activates the config on its own,
but without support for `strategy = "dynamic";` to avoid having to
duplicate the Perl implementation here. Instead, either
`reload`/`restart`/`none` is the default and can be overridden with
`nixos-nspawn --reload` / `nixos-nspawn --restart`. Since this is a
completely manual change anyways, this is IMHO good-enough for now. The
same applies to `nixos-nspawn rollback`.

Also, the rendered `.network`-units now support addresses just like
declarative containers do with the exception of IPv6 SLAAC because I'd
have to imperatively change `radvd` for this which is out of scope[1].

Finally, the test was enhanced to cover more cases related to the new
features.

[1] Actually, this would introduce too much impurity anyways. Instead,
    `networkd` should implement IPv6  SLAAC for nspawn on its own so we
    can remove `radvd` and properly implement this here.
---
 .../containers-next/container-profile.nix     |   3 +-
 nixos/tests/containers-next-imperative.nix    | 138 ++++++++++++++++--
 nixos/tests/containers-next.nix               |   6 +-
 .../nixos-nspawn/eval-container.nix           |  25 +++-
 .../nixos-nspawn/nixos-nspawn.py              | 122 +++++++++++++---
 5 files changed, 254 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/container-profile.nix b/nixos/modules/virtualisation/containers-next/container-profile.nix
index da3fbc70c9f3..c55309fac579 100644
--- a/nixos/modules/virtualisation/containers-next/container-profile.nix
+++ b/nixos/modules/virtualisation/containers-next/container-profile.nix
@@ -19,12 +19,13 @@
       "/run/current-system/sw/bin/true"
     ];
 
+    # Containers are supposed to use systemd-networkd to have a proper
+    # networking stack even during boot-up.
     networking = {
       useHostResolvConf = false;
       useDHCP = false;
       useNetworkd = true;
     };
-
     systemd.network.networks."20-host0" = {
       matchConfig = {
         Virtualization = "container";
diff --git a/nixos/tests/containers-next-imperative.nix b/nixos/tests/containers-next-imperative.nix
index 02294c63eb60..f36162f49148 100644
--- a/nixos/tests/containers-next-imperative.nix
+++ b/nixos/tests/containers-next-imperative.nix
@@ -7,6 +7,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
   nodes =
     let
       base = { config, pkgs, ... }: {
+        # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
+        # can assign IPv4 addresses to containers.
+        time.timeZone = "Europe/Berlin";
+        networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
         environment.systemPackages = [ pkgs.nixos-nspawn pkgs.jq ];
         nix.nixPath = [ "nixpkgs=${../..}" ];
         nix.useSandbox = false;
@@ -15,6 +19,13 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         virtualisation.writableStore = true;
         system.extraDependencies = [ pkgs.hello ];
 
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          interfaces.eth0.useDHCP = true;
+          interfaces.eth1.useDHCP = true;
+        };
+
         # from containers-imperative.nix
         virtualisation.pathsInNixDB = let
           emptyContainer = import ../lib/eval-config.nix {
@@ -27,6 +38,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
           stdenv stdenvNoCC emptyContainer.config.containers.foo.path
           libxslt desktop-file-utils texinfo docbook5 libxml2
           docbook_xsl_ns xorg.lndir documentation-highlighter sudo-nspawn
+          nginxStable coreutils gixy mailcap
         ];
       };
     in {
@@ -34,6 +46,11 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         imports = [ base ];
         nixos.containers.instances.bar = {
           config.environment.systemPackages = [ pkgs.hello ];
+          zone = "foo";
+        };
+
+        nixos.containers.zones = {
+          foo.hostAddresses = [ "10.100.200.1/24" ];
         };
       };
       only_imperative = { pkgs, ... }: {
@@ -41,7 +58,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       };
     };
 
-  testScript = ''
+  testScript = let empty = pkgs.writeText "foo.nix" "{ config.nixpkgs = \"${../..}\"; }"; in ''
     start_all()
 
     def create_container(vm):
@@ -93,10 +110,30 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         # expect actual error
         assert "Experimental `sharedNix'-feature isn't supported for imperative containers!" in out
 
+        # Broken state will be left around for debugging purposes,
+        # but must be cleaned up properly, when removing.
+        only_imperative.fail(
+            "nixos-nspawn --show-trace create bar ${empty}"
+        )
+        only_imperative.succeed("nixos-nspawn remove bar")
+        only_imperative.succeed(
+            "nixos-nspawn create bar ${empty}"
+        )
+
     with subtest("Update / Rollback"):
+        out = only_imperative.fail(
+            "nixos-nspawn 2>&1 create bar23 ${pkgs.writeText "bar23.nix" ''
+              {
+                config.activation.strategy = "dynamic";
+                config.nixpkgs = "${../..}";
+              }
+            ''}"
+        )
+
+        assert "`dynamic` is currently not supported!" in out
         only_imperative.succeed("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
-        only_imperative.succeed(
-            "nixos-nspawn update foo --config ${pkgs.writeText "foo2.nix" ''
+        out = only_imperative.succeed(
+            "nixos-nspawn update 2>&1 foo --reload --config ${pkgs.writeText "foo2.nix" ''
               {
                 config.nixpkgs = "${../..}";
                 config.config = { pkgs, ... }: {};
@@ -104,18 +141,101 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
             ''}"
         )
 
-        profile_actual = only_imperative.succeed(
-            "readlink -f /nix/var/nix/profiles/per-nspawn/foo/system/bin/switch-to-configuration"
-        ).strip()
+        assert "Reloading container foo" in out
 
-        only_imperative.succeed(
-            f"nsenter -t $(machinectl show foo --property Leader --value) -m -u -U -i -n -p -- {profile_actual} test"
+        only_imperative.fail(
+            "systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'"
         )
 
+        only_imperative.succeed("test 2 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
+        only_imperative.succeed("nixos-nspawn rollback foo --reload")
+
+        only_imperative.wait_until_succeeds("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
+
+        # Existing container cannot be re-created
         only_imperative.fail(
-            "systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'"
+            "nixos-nspawn create foo ${empty}"
+        )
+
+    with subtest("Networking"):
+        # Container is in the host network-namespace by default, so no own IP.
+        only_imperative.fail("ping -c4 foo")
+        out = only_imperative.succeed(
+            "nixos-nspawn create foonet ${pkgs.writeText "foo2.nix" ''
+              {
+                config.nixpkgs = "${../..}";
+                config.config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                config.network = {};
+                config.forwardPorts = [ { hostPort = 8080; containerPort = 80; } ];
+              }
+            ''}"
+        )
+
+        assert "Warning: IPv6 SLAAC currently not supported for imperative containers!" in out
+
+        # RFC1918 private IP assigned via DHCP
+        only_imperative.wait_until_succeeds("ping -c4 foonet")
+
+        only_imperative.succeed("curl --fail -i >&2 foonet:80")
+        host_ip = only_imperative.succeed("ip --json a s ve-foonet | jq '.[].addr_info|.[]|select(.local|startswith(\"192.168\"))|.local' -r").strip()
+        only_imperative.succeed(f"curl --fail -i >&2 {host_ip}:8080")
+
+        only_imperative.succeed("test -e /etc/systemd/network/20-ve-foonet.network")
+
+        # Proper cleanup
+        only_imperative.succeed("nixos-nspawn remove foonet")
+        only_imperative.wait_until_fails("ping -c4 foonet")
+        only_imperative.fail("test -e /etc/systemd/network/20-ve-foonet.network")
+
+        imperative_and_declarative.succeed(
+            "nixos-nspawn create foozone ${pkgs.writeText "foo2.nix" ''
+              {
+                config.nixpkgs = "${../..}";
+                config.config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                config.network = {};
+                config.zone = "foo";
+              }
+            ''}"
+        )
+
+        imperative_and_declarative.wait_until_succeeds("ip a s vb-foozone")
+        imperative_and_declarative.fail("ip a s ve-foozone")
+
+        # Don't start a container if zone does not exist
+        imperative_and_declarative.fail(
+            "nixos-nspawn create foozone2 ${pkgs.writeText "foo2.nix" ''
+              {
+                config.nixpkgs = "${../..}";
+                config.config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                config.network = {};
+                config.zone = "foo2";
+              }
+            ''}"
+        )
+
+    with subtest("Removal"):
+        only_imperative.succeed("nixos-nspawn remove foo")
+        only_imperative.fail("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
+        only_imperative.fail("test -e /etc/systemd/nspawn/foo.nspawn")
+
+    with subtest("Static networking"):
+        only_imperative.succeed(
+            "nixos-nspawn create foonet2 ${pkgs.writeText "foonet2.nix" ''
+              {
+                config.nixpkgs = "${../..}";
+                config.network.v4.static = {
+                  containerPool = [ "10.42.42.2/24" ];
+                  hostAddresses = [
+                    "10.42.42.1/24"
+                  ];
+                };
+              }
+            ''}"
         )
 
+        only_imperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
+        only_imperative.succeed("machinectl status foonet2 | grep 10.42.42.2")
+
     only_imperative.shutdown()
     imperative_and_declarative.shutdown()
   '';
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index b7f7616a2172..a759cc81ccf0 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -168,9 +168,9 @@ in {
       container0 = {
         network.v6.static = {
           containerPool = [ "fd24::2/64" ];
-            hostAddresses = [
-              "fd24::3/64"
-            ];
+          hostAddresses = [
+            "fd24::3/64"
+          ];
         };
         network.v6.addrPool = lib.mkForce [];
         credentials = [
diff --git a/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
index e13cc3fcec2f..f7a870b7fff4 100644
--- a/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
+++ b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
@@ -12,23 +12,38 @@ let
   dummy = (import (nixpkgs + "/lib")).evalModules {
     modules = [
       (nixpkgs + "/nixos/modules/misc/assertions.nix")
-      { options = builtins.removeAttrs neededOptions [ "rendered" ]; }
+      { options = (builtins.removeAttrs neededOptions [ "rendered" ]); }
       {
         instances.imperative = lib.mkMerge [
           config
-          { nixpkgs = lib.mkDefault nixpkgs; }
+          {
+            nixpkgs = lib.mkDefault nixpkgs;
+            activation.strategy = lib.mkDefault "restart";
+          }
         ];
       }
-      {
+      ({ config, ... }: {
         instances.imperative.config.imports = [
-          (nixpkgs + "/nixos/modules/virtualisation/containers-next/container-profile.nix")
+          (import (nixpkgs + "/nixos/modules/virtualisation/containers-next/container-profile.nix"))
+          {
+            systemd.network = {
+              networks."20-host0".address =
+                (if config.instances.imperative.network != null
+                  then config.instances.imperative.network.v6.static.containerPool
+                    ++ config.instances.imperative.network.v4.static.containerPool
+                  else []);
+            };
+          }
         ];
-      }
+      })
       ({ config, ... }: {
         assertions = [
           { assertion = config.instances.imperative.sharedNix;
             message = "Experimental `sharedNix'-feature isn't supported for imperative containers!";
           }
+          { assertion = config.instances.imperative.activation.strategy != "dynamic";
+            message = "`dynamic` is currently not supported!";
+          }
         ];
       })
     ];
diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
index 19ecf63ec8d5..28fb25ccf66c 100755
--- a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
+++ b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
@@ -1,10 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p python3 -i python3 python3Packages.rich
 
-# TODO
-# * support for extra-options
-# * activation
-
 from argparse import ArgumentParser
 from configparser import ConfigParser, Interpolation
 from glob import glob
@@ -154,7 +150,7 @@ class Container:
         return 'imperative' if self.is_imperative() else 'declarative'
 
     def list_generations(self):
-        profile_dir = f"{PROFILE_BASE}/{self.name}"
+        profile_dir = self.__profile_dir()
         run([
             "nix-env",
             "-p",
@@ -162,8 +158,10 @@ class Container:
             "--list-generations"
         ], log_raw=True)
 
-    def rollback(self):
-        profile_dir = f"{PROFILE_BASE}/{self.name}"
+    def rollback(self, strategy=None):
+        data = self.__cfg_repr()
+
+        profile_dir = self.__profile_dir()
         run([
             "nix-env",
             "-p",
@@ -171,6 +169,12 @@ class Container:
             "--rollback"
         ], log_raw=True)
 
+        self.__activate(
+            data=data,
+            path=self.__nix_path(),
+            strategy=strategy
+        )
+
     def remove(self):
         logging.info(f"Removing {self.name}...")
         run(["machinectl", "poweroff", self.name], must_succeed=False)
@@ -178,8 +182,9 @@ class Container:
         logging.info(f"Removing nspawn unit {self.path}")
         try:
             remove(self.path)
+            remove(f'/etc/systemd/network/20-ve-{self.name}.network')
         except FileNotFoundError:
-            logging.warn(f"{self.path} doesn't exist! Continuing with cleanup anyways")
+            logging.warn(f"{self.path} or network unit doesn't exist! Continuing with cleanup anyways")
 
         rmtree(f"{PROFILE_BASE}/{self.name}", ignore_errors=True)
 
@@ -195,7 +200,7 @@ class Container:
                     f"Profile for {self.name} already exists! Perhaps some dirty state? Try removing with `remove'."
                 )
         else:
-            profile_dir = f"{PROFILE_BASE}/{self.name}"
+            profile_dir = self.__profile_dir()
 
         eval_code = getenv('NIXOS_NSPAWN_EVAL', '@eval@')
         trace_arg = None if not show_trace else "--show-trace"
@@ -207,41 +212,66 @@ class Container:
             args.append(trace_arg)
         run(args)
 
-        return path.realpath(f"{profile_dir}/system")
+        return self.__nix_path()
 
-    def install_container(self, nix_expr, update=False, show_trace=False):
+    def install_container(self, nix_expr, update=False, show_trace=False, strategy=None):
         if not self.pending and not update:
             raise Exception(f"Container {self.name} already exists!")
 
-        path = self.build_nixos_config(nix_expr, update, show_trace)
-
-        with open(f"{path}/data") as f:
-            data = loads(f.read())
+        path_ = self.build_nixos_config(nix_expr, update, show_trace)
+        data = self.__cfg_repr()
 
         makedirs("/etc/systemd/nspawn", exist_ok=True)
 
+        if data['zone'] is not None and not path.exists(f"/sys/class/net/vz-{data['zone']}"):
+            raise Exception(f"Virtual zone {data['zone']} does not exist!")
+
         zone = "" if data['zone'] is None else f"Zone={data['zone']}"
         ephemeral = "" if not data['ephemeral'] else "Ephemeral=true"
         link_journal = "" if ephemeral != "" else "LinkJournal=guest"
+        private_network_text = "" if data['network'] is None else "Private=true\nVirtualEthernet=true"
         port_text = ""
         for p in data['forwardPorts']:
             port_text += f"Port={p}\n"
 
-        if data['network'] is not None:
-            network_file = f'/etc/systemd/network/20-ve-{self.name}'
+        if data['network'] is not None and data['zone'] is None:
+            network_file = f'/etc/systemd/network/20-ve-{self.name}.network'
+            nat_text = "IPMasquerade=yes" if data['network']['v4']['nat'] else ""
+            addr_text = ""
+            if data['network']['v6']['addrPool'] != []:
+                print('Warning: IPv6 SLAAC currently not supported for imperative containers!')
+
+            network_cfgs = [
+                data['network']['v4']['addrPool'],
+                data['network']['v6']['addrPool'],
+                data['network']['v4']['static']['hostAddresses'],
+                data['network']['v6']['static']['hostAddresses'],
+            ]
+            for ips in network_cfgs:
+                if ips != []:
+                    addr_text += "".join(f"Address={i}\n" for i in ips)
+
             with open(network_file, 'w+') as f:
                 f.write(f"""
 [Match]
 Driver=veth
 Name=ve-{self.name}
 [Network]
+{addr_text}
+DHCPServer=yes
+EmitLLDP=customer-bridge
+IPForward=yes
+{nat_text}
+LLDP=yes
 """)
 
+            run(["systemctl", "restart", "systemd-networkd"])
+
         with open(self.path, 'w+') as f:
             f.write(f"""
 [Exec]
 Boot=false
-Parameters={path}/init
+Parameters={path_}/init
 PrivateUsers=yes
 X-ActivationStrategy={data['activation']['strategy']}
 X-Imperative=1
@@ -255,6 +285,7 @@ PrivateUsersChown=yes
 [Network]
 {zone}
 {port_text}
+{private_network_text}
 """)
 
         logging.info(f"Creating state-directory {self.name}")
@@ -263,9 +294,40 @@ PrivateUsersChown=yes
             open(f"/var/lib/machines/{self.name}/etc/os-release", 'w').close()
 
         self.pending = False
-        logging.info(f"Booting new container {self.name}")
         sync()
-        run(["machinectl", "start", self.name])
+
+        if update:
+            self.__activate(data, path_, strategy)
+        else:
+            logging.info(f"Booting new container {self.name}")
+            run(["machinectl", "start", self.name])
+
+    def __activate(self, data, path, strategy):
+        if strategy is None:
+            strategy = data['activation']['strategy']
+        if strategy == 'restart':
+            logging.info(f"Rebooting container {self.name}")
+            run(["machinectl", "reboot", self.name])
+        else:
+            logging.info(f"Reloading container {self.name}")
+            pid, _ = run(
+                ['machinectl', 'show', self.name, '--property', 'Leader', '--value'],
+                return_stdout=True
+            )
+            run([
+                "nsenter",
+                "-t",
+                pid.strip(),
+                "-m",
+                "-u",
+                "-U",
+                "-i",
+                "-n",
+                "-p",
+                "--",
+                f"{path}/bin/switch-to-configuration",
+                "test"
+            ])
 
     def __machinectl_property(self, prop, default='<unknown>'):
         str_ret, exit = run(
@@ -297,6 +359,16 @@ PrivateUsersChown=yes
         self.files = extract('Files', parser)
         self.network = extract('Network', parser)
 
+    def __profile_dir(self):
+        return f"{PROFILE_BASE}/{self.name}"
+
+    def __nix_path(self):
+        return path.realpath(f"{self.__profile_dir()}/system")
+
+    def __cfg_repr(self):
+        with open(f"{self.__nix_path()}/data") as f:
+            return loads(f.read())
+
 
 def create_container(name, expect_imperative=False, pending=False):
     container = Container(
@@ -335,11 +407,12 @@ def op_list(args):
 def op_update(args):
     name = args.name
     cfg = args.config
+    strategy = 'reload' if args.reload else ('restart' if args.restart else None)
 
     create_container(
         name,
         expect_imperative=True
-    ).install_container(cfg, update=True, show_trace=args.show_trace)
+    ).install_container(cfg, update=True, show_trace=args.show_trace, strategy=strategy)
 
 
 def op_remove(args):
@@ -359,7 +432,8 @@ def op_list_gens(args):
 
 
 def op_rollback(args):
-    create_container(args.name, expect_imperative=True).rollback()
+    strategy = 'reload' if args.reload else ('restart' if args.restart else None)
+    create_container(args.name, expect_imperative=True).rollback(strategy=strategy)
 
 
 if __name__ == '__main__':
@@ -393,6 +467,8 @@ if __name__ == '__main__':
     # expression (as used by `create`) to it.
     update = cmd.add_parser('update')
     update.add_argument('name', help='Name of the container')
+    update.add_argument('--reload', help='Whether to reload the container', action='store_true')
+    update.add_argument('--restart', help='Whether to restart the container', action='store_true')
     update.add_argument('--config', help='Configuration file to use to update the container')
 
     # Wrapper for `nix-env --list-generations` on an imperative container.
@@ -402,6 +478,8 @@ if __name__ == '__main__':
     # Wrapper for `nix-env --rollback` on an imperative container.
     rollback = cmd.add_parser('rollback')
     rollback.add_argument('name', help='Name of the container')
+    rollback.add_argument('--reload', help='Whether to reload the container', action='store_true')
+    rollback.add_argument('--restart', help='Whether to restart the container', action='store_true')
 
     args = parser.parse_args()
     dst = args.subcmd
