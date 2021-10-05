From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/79] nixos/tests/containers-next/wireguard: init
Date: Tue, 05 Oct 2021 19:47:22 +0000
Message-ID: <140669.patch.b81a27657c57@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/b81a27657c57cfc4f1289224f9d2b43aeaa2896b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This... kinda escalated. Context: I disliked the current networking
setup I have using RFC108 containers since it's entirely static, i.e.
without making use of DHCP/RA from the new module.

This was an attempt to draft an alternative solution. I.e. to create a
VPN tunnel between a bunch of servers and give a subnet of that to a
virtual zone containing several containers. Address delegation from the
subnet's pool is taken care of by the module automatically, so one can
easily spin up new containers without much effort (which is especially
useful with improved support for imperative containers).

The only problem was that I wanted to have DNS for each container.
Normally that's done via `nss-mymachines(8)`, however it only applies to
the container's host. Also, resolved is orthogonal to that, the NSS
lookups defined in `/etc/nsswitch.conf` usually invoke `nss-resolve(8)`
for DNS from resolved and then mymachines for machined.

Since the addresses are exposed via DBus, they can be obtained by a DBus
query which is now connected using some glue code written in Lua to
kresd which serves as DNS inside the VPN.
---
 jobset.nix                                    |   1 +
 nixos/tests/all-tests.nix                     |   1 +
 .../machined-hostnames-to-dns.lua             |  82 +++++++++
 nixos/tests/containers-next/wireguard.nix     | 157 ++++++++++++++++++
 4 files changed, 241 insertions(+)
 create mode 100644 nixos/tests/containers-next/machined-hostnames-to-dns.lua
 create mode 100644 nixos/tests/containers-next/wireguard.nix

diff --git a/jobset.nix b/jobset.nix
index 27fec73c36ca..e9b99a75a504 100644
--- a/jobset.nix
+++ b/jobset.nix
@@ -14,5 +14,6 @@ in
     migration = release.tests.containers-next-migration;
     activation = release.tests.containers-next-config-activation;
     imperative = release.tests.containers-next-imperative;
+    wireguard = release.tests.containers-next-wireguard;
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f8da8f236573..a8e7b0bd3108 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -145,6 +145,7 @@ in {
   containers-next-macvlan = handleTest ./containers-next/macvlan.nix {};
   containers-next-migration = handleTest ./containers-next/migration.nix {};
   containers-next-config-activation = handleTest ./containers-next/config-activation.nix {};
+  containers-next-wireguard = handleTest ./containers-next/wireguard.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
   containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
   containers-ephemeral = handleTest ./containers-ephemeral.nix {};
diff --git a/nixos/tests/containers-next/machined-hostnames-to-dns.lua b/nixos/tests/containers-next/machined-hostnames-to-dns.lua
new file mode 100644
index 000000000000..3e7dac0f9b1d
--- /dev/null
+++ b/nixos/tests/containers-next/machined-hostnames-to-dns.lua
@@ -0,0 +1,82 @@
+local ldbus = require('ldbus')
+local ffi = require('ffi')
+
+local function nspawn_to_dns(state, req)
+  local system_bus = ldbus.bus.get('system')
+  local qry = req:current()
+
+  local name = string.gmatch(kres.dname2str(qry.sname), "[^\\.]+")()
+  local dns_query_msg = ldbus.message.new_method_call(
+    'org.freedesktop.machine1',
+    '/org/freedesktop/machine1/machine/' .. name,
+    'org.freedesktop.machine1.Machine',
+    'GetAddresses'
+  )
+
+  local top_iter = ldbus.message.iter.new()
+
+  dns_query_msg:iter_init_append(top_iter)
+  local reply = system_bus:send_with_reply_and_block(dns_query_msg)
+  if reply == nil then return state end
+
+  local answer = req:ensure_answer()
+  if answer == nil then return nil end
+  ffi.C.kr_pkt_make_auth_header(answer)
+
+  answer:rcode(kres.rcode.NOERROR)
+  local type = qry.stype
+  if not (type == kres.type.A or type == kres.type.AAAA) then
+    return kres.DONE
+  end
+
+  reply:iter_init(top_iter)
+
+  assert(top_iter:get_arg_type() == ldbus.types.array)
+
+  ip_record = top_iter:recurse()
+  while true do
+    if not (ip_record:get_arg_type() == ldbus.types.struct) then
+      return kres.DONE
+    end
+
+    data = ip_record:recurse()
+    ip_type = data:get_basic()
+
+    if (ip_type == 2 and type == kres.type.A) or (ip_type == 10 and type == kres.type.AAAA) then
+      local addr = {}
+      if not data:next() then break end
+      assert(data:get_arg_type() == ldbus.types.array)
+      local ip = data:recurse()
+      while true do
+        local raw = ip:get_basic()
+        if ip_type == 2 then
+          raw = string.char(raw)
+        end
+
+        table.insert(addr, raw)
+        if not ip:next() then break end
+      end
+
+      if ip_type == 2 then
+        answer:begin(kres.section.ANSWER)
+        answer:put(qry.sname, 900, answer:qclass(), kres.type.A, table.concat(addr, ""))
+        return kres.DONE
+      else
+        first_block = (addr[1] * 256) + addr[2]
+        if not (65152 <= first_block and first_block <= 65215) then -- fe80::/10
+          local out = {}
+          for i=1,16,1 do
+            table.insert(out, string.char(addr[i]))
+          end
+          answer:begin(kres.section.ANSWER)
+          answer:put(qry.sname, 900, answer:qclass(), kres.type.AAAA, table.concat(out, ""))
+          return kres.DONE
+        end
+      end
+    end
+
+    if not ip_record:next() then break end
+  end
+
+  return kres.DONE
+end
diff --git a/nixos/tests/containers-next/wireguard.nix b/nixos/tests/containers-next/wireguard.nix
new file mode 100644
index 000000000000..d1c5d4e7f2f5
--- /dev/null
+++ b/nixos/tests/containers-next/wireguard.nix
@@ -0,0 +1,157 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: let
+  keypairs = { inherit (import ../wireguard/snakeoil-keys.nix) peer0 peer1; };
+
+  base = { config, pkgs, ... }: {
+    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
+    networking = {
+      useNetworkd = true;
+      useDHCP = false;
+      interfaces.eth0.useDHCP = true;
+      firewall.allowedUDPPorts = [ 23542 ];
+    };
+    systemd.network = {
+      netdevs."20-wg0" = {
+        netdevConfig = { Kind = "wireguard"; Name = "wg0"; };
+        wireguardConfig = {
+          ListenPort = 23542;
+          PrivateKeyFile = pkgs.writeText
+            "wg0-priv"
+            keypairs.${config.networking.hostName}.privateKey;
+        };
+      };
+      networks."20-wg0" = {
+        matchConfig.Name = "wg0";
+        networkConfig = {
+          IPForward = "yes";
+          DHCP = "no";
+          DNS = "192.168.20.2";
+        };
+      };
+    };
+  };
+in {
+  name = "containers-next-wireguard";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes = {
+    peer0 = { pkgs, ... }: {
+      imports = [ base ];
+      services.resolved.dnssec = "false";
+      systemd.network = {
+        netdevs."20-wg0".wireguardPeers = [ {
+          wireguardPeerConfig = {
+            PublicKey = keypairs.peer1.publicKey;
+            AllowedIPs = [ "192.168.23.0/22" "fd42:23:dead:42::/56" ];
+            Endpoint = "192.168.1.2:23542";
+          };
+        } ];
+        networks."20-wg0".address = [ "192.168.20.1/22" "fd42:23:dead:42::1/56" ];
+      };
+    };
+    peer1 = { pkgs, ... }: {
+      imports = [ base ];
+      networking.firewall.allowedUDPPorts = [ 67 68 53 ];
+
+      services.resolved.enable = false;
+      systemd.network = {
+        netdevs."20-wg0".wireguardPeers = [ {
+          wireguardPeerConfig = {
+            PublicKey = keypairs.peer0.publicKey;
+            AllowedIPs = [ "192.168.23.0/22" "fd42:23:dead:42::/56" ];
+            Endpoint = "192.168.1.1:23542";
+          };
+        } ];
+        networks."20-wg0".address = [ "192.168.20.2/22" "fd42:23:dead:42::2/56" ];
+      };
+
+      nixos.containers.zones.zone0 = {
+        v4.addrPool = [ "192.168.23.1/24" ];
+        v6.addrPool = [ "fd42:23:dead:43::/64" ];
+      };
+      nixos.containers.instances = {
+        container0 = {
+          activation.strategy = "dynamic";
+          zone = "zone0";
+        };
+      };
+
+      services.kresd = {
+        enable = true;
+        listenPlain = map (x: "${x}:53") [
+          "127.0.0.1" "192.168.20.2"
+        ];
+        extraConfig = ''
+          modules = {
+            'hints > iterate',
+          }
+          hints['peer0.vpn'] = '192.168.20.1'
+          hints['peer1.vpn'] = '192.168.20.2'
+          hints['peer0.vpn'] = 'fd42:23:dead:42::1'
+          hints['peer1.vpn'] = 'fd42:23:dead:42::2'
+
+          ${builtins.readFile ./machined-hostnames-to-dns.lua}
+
+          policy.add(policy.suffix(nspawn_to_dns, policy.todnames({'zone0.peer1.vpn'})))
+        '';
+      };
+
+      systemd.services."kresd@".environment = let
+        lua = pkgs.luajitPackages.lua.withPackages (p: [p.ldbus]);
+      in {
+        LUA_CPATH = "${lua}/lib/lua/${lua.luaversion}/?.so;";
+        LUA_PATH = "${lua}/share/lua/${lua.luaversion}/?.lua;";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    peer0.wait_for_unit("multi-user.target")
+    peer1.wait_for_unit("multi-user.target")
+
+    def get_container_ip(name, ip_version):
+        if ip_version == 4:
+            return peer1.succeed(f"machinectl status {name} | grep '192.168.23' | cut -d: -f2 | xargs echo").rstrip()
+        else:
+            return peer1.succeed(f"machinectl status {name} | grep 'fd42:23' | xargs echo").rstrip()
+
+    with subtest("WireGuard tunnel is up"):
+        peer1.wait_until_succeeds("ping -c4 192.168.1.1 >&2")
+        peer0.wait_until_succeeds("ping -c4 192.168.1.2 >&2")
+
+        peer1.wait_until_succeeds("ping -c4 192.168.20.1 >&2")
+        peer0.wait_until_succeeds("ping -c4 192.168.20.2 >&2")
+        peer1.wait_until_succeeds("ping -c4 fd42:23:dead:42::1 >&2")
+        peer0.wait_until_succeeds("ping -c4 fd42:23:dead:42::2 >&2")
+
+    with subtest("IPv4 connectivty to container"):
+        peer1.succeed("ping -4 -c4 container0 >&2")
+        peer0.succeed(f"ping -c4 {get_container_ip('container0', 4)} >&2")
+
+    with subtest("IPv6 connectivity to container"):
+        peer1.succeed("ping -6 -c4 container0 >&2")
+        peer0.succeed(f"ping -c4 {get_container_ip('container0', 6)} >&2")
+
+    with subtest("DNS"):
+        for ip_version in [4, 6]:
+            peer1.wait_until_succeeds(f"ping -c4 -{ip_version} >&2 peer0.vpn")
+            peer0.wait_until_succeeds(f"ping -c4 -{ip_version} >&2 peer1.vpn")
+
+            peer1.succeed(f"ping -c4 -{ip_version} >&2 container0.zone0.peer1.vpn")
+            peer0.succeed(f"ping -c4 -{ip_version} >&2 container0.zone0.peer1.vpn")
+
+        # other records don't give NXDOMAIN
+        peer1.succeed("${pkgs.bind.dnsutils}/bin/dig @192.168.20.2 -t MX container0.zone0.peer1.vpn | grep -v NXDOMAIN")
+
+        # tries to recurse it via other nameservers which times out in the sandbox
+        peer1.fail("${pkgs.bind.dnsutils}/bin/dig @192.168.20.2 container42.zone0.peer1.vpn")
+        peer1.succeed("networkctl down vb-container0")
+        peer1.wait_until_fails("ping -c4 container0")
+        peer1.succeed("${pkgs.bind.dnsutils}/bin/dig @192.168.20.2 container0.zone0.peer1.vpn | grep NOERROR")
+
+    peer0.shutdown()
+    peer1.shutdown()
+  '';
+})
