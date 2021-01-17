From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/openvpn: add network namespace support
Date: Sun, 17 Jan 2021 15:58:09 +0000
Message-ID: <109643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109643
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working enough for me so far but may benefit from reviews and tests before being merged.
I am not sure how to handle the `DNS` option from `DHCP`, currently `/etc/netns/${netns}/resolv.conf` is always set (`ip netns` bind mounting it onto `/etc/resolv.conf`) but maybe it should be guarded by a NixOS option. I've also not tested the interaction with `updateResolvConf`.

###### Motivation for this change
Add [network namespace](https://www.man7.org/linux/man-pages/man8/ip-netns.8.html) support to OpenVPN.
This enables to move the OpenVPN interface and selected systemd services in a dedicated network namespace without the physical network interfaces.

###### Things done
- [X] Add `services.netns` module to create network namespaces and have systemd services depend upon it.
- [X] Add `services.netns.${netns}.sysctl` to configure `sysctl`s within network namespaces, and inherit defaults from `boot.kernel.sysctl`.
- [X] Add `services.netns.${netns}.nftables` to configure the firewall using `nftables` within network namespaces, iif. `networking.nftables.enable` is `true`.
- [X] Move to `services.openvpn.settings` option using `freeformType`.
- [X] Add option `services.openvpn.server.${server}.netns`. Note that this requires `script-security = 2` because after `ip link` has moved `openvpn`'s device the network configuration has to be done from scratch within the network namespace.
- [X] Alias `services.openvpn.server.${server}.{up,down}` to `services.openvpn.server.${server}.settings.{up,down}`, using `mkAliasAndWrapDefsWithPriority`.
- [X] Add `services.openvpn.server.${server}.enable`.

###### Example
This creates the `riseup` network namespace, start an `openvpn` in the initial network namespace, and then move `openvpn`'s interface to that `riseup` network namespace.
```nix
{ pkgs, lib, config, ... }:
let
  netns = "riseup";
  inherit (config.services) openvpn;
  apiUrl = "https://api.black.riseup.net/3/cert";
  ca = pkgs.fetchurl {
    url = "https://black.riseup.net/ca.crt";
    hash = "sha256-Zdvnfz2k7iWlbgmmcUJrpJZ1dp7o0qXeJhP0HWJD7ro=";
  } + "";
  key-cert = "/run/openvpn-${netns}/key+cert.pem";
in
{
services.openvpn.servers.${netns} = {
  inherit netns;
  settings = {
    remote =
      # amsterdam
      ["212.83.182.127" "212.83.165.160" "212.129.4.141"] ++
      # miami
      ["37.218.244.249" "37.218.244.251"] ++
      # montreal
      ["199.58.83.10" "199.58.83.10" "199.58.83.12"] ++
      # new-york
      ["185.220.103.12"] ++
      # paris
      ["212.83.146.228" "212.83.143.67" "163.172.126.44"] ++
      # seattle
      ["198.252.153.28" "198.252.153.28"] ++
      [];
    remote-random = true;
    port = "443";
    proto = "tcp";
    inherit ca;
    key = key-cert;
    cert = key-cert;

    auth = "SHA1";
    cipher = "AES-128-CBC";
    client = true;
    dev = "ov-${netns}";
    dev-type = "tun";
    keepalive = "10 30";
    nobind = true;
    persist-key = true;
    persist-tun = true;
    remote-cert-tls = "server";
    reneg-sec = 0;
    script-security = 2;
    tls-cipher = "DHE-RSA-AES128-SHA";
    tls-client = true;
    tun-ipv6 = true;
    up-restart = true;
    verb = 3;
  };
};
systemd.services."openvpn-${netns}" = {
  preStart = ''
    set -e
    ${pkgs.curl}/bin/curl -X POST --cacert ${ca} -o ${key-cert} -Ls ${apiUrl}
    chmod 700 ${key-cert}
  '';
  serviceConfig = {
    RuntimeDirectory = [ "openvpn-${netns}" ];
    RuntimeDirectoryMode = "0700";
  };
};
networking.nftables.ruleset = ''
  add rule inet filter fw2net meta skuid root tcp dport 443 counter accept comment "OpenVPN Riseup"
'';
services.netns.namespaces.${netns} = {
  nftables = ''
    include "${../../../../networking/nftables.txt}"
    table inet filter {
      chain input {
        type filter hook input priority filter
        policy drop
        iifname lo accept
        jump check-tcp
        ct state { established, related } accept
        jump accept-connectivity-input
        jump check-broadcast
        ct state invalid drop
      }
      chain forward {
        type filter hook forward priority filter
        policy drop
        jump accept-connectivity-forward
      }
      chain output {
        type filter hook output priority filter
        policy drop
        oifname lo accept
        ct state { related, established } accept
        jump accept-connectivity-output
      }
    }
  '';
};
}
```
This excerpt puts `transmission` in that `riseup` network namespace.
```nix
let
  netns = "riseup";
  inherit (config.services) transmission;
in
{                         
  systemd.services.transmission = {
    after = [ "netns-${netns}.service" ];
    requires = [ "netns-${netns}.service" ];
    unitConfig.JoinsNamespaceOf = ["netns-${netns}.service"];
    # Alternatively: serviceConfig.NetworkNamespacePath = "/var/run/netns/${netns}";
    serviceConfig.BindReadOnlyPaths = ["/etc/netns/${netns}/resolv.conf:/etc/resolv.conf"];
    serviceConfig.PrivateNetwork = true;
  };
  # Open the firewall within the riseup network namespace.
  services.netns.namespaces.${netns}.nftables = ''
    table inet filter {
      chain input {
        meta l4proto { tcp, udp } th dport ${toString transmission.settings.peer-port} counter accept comment "Transmission"
      }
      chain output {
        meta skuid ${transmission.user} counter accept comment "Transmission"
      }
    }
  '';
}
```
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109643
base-commit: 86122fa2bb8b9a36356202ce85add9e3de821886
