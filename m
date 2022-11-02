From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prometheus Node Exporter doesn't output interface stats
Date: Wed, 02 Nov 2022 17:45:25 +0000
Message-ID: <199201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199201
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Prometheus Node Exporter doesn't provide `node_network_receive_bytes_total` and some other anymore.

The logs (`journalctl -eu prometheus-node-exporter`) show the following:
```
Nov 02 18:12:34 gatekeeper node_exporter[830]: ts=2022-11-02T17:12:34.848Z caller=collector.go:169 level=error msg="collector failed" name=netdev duration_seconds=1.7679e-05 err="couldn't get netstats: socket: address family not supported by protocol"
```
### Steps To Reproduce

Run Prometheus Node Exporter:
```
services.prometheus.exporters.node.enable = true;
```
Show metric:
```
curl http://localhost:9100/metrics | grep node_network_receive_bytes_total
```
It will not output anything, but something like this should appear:
```
# TYPE node_network_receive_bytes_total counter
node_network_receive_bytes_total{device="ens3"} 1.43789436e+08
node_network_receive_bytes_total{device="lo"} 181738
node_network_receive_bytes_total{device="wg-monitoring"} 4.682062e+07
node_network_receive_bytes_total{device="wg-vpn"} 0
```
### Fix

The systemd unit of Prometheus Node Exporter is denying access to `AF_NETLINK`.
I can can override the systemd unit and it works again.
```
systemd.services."prometheus-node-exporter".serviceConfig.RestrictAddressFamilies = [ "AF_NETLINK" ];
```
### Notify maintainers

@WilliButz

### Metadata
Using nixpkgs 412b9917cea092f3d39f9cd5dead4effd5bc4053
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`                            
 - host os: `Linux 5.15.75, NixOS, 22.11 (Raccoon)`                                                                    
 - multi-user?: `yes`                                                                                                  
 - sandbox: `yes`                                      
 - version: `nix-env (Nix) 2.11.0`                    
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199201
