From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus-node-exporter systemd collector is broken in unstable
Date: Tue, 12 Oct 2021 04:50:29 +0000
Message-ID: <141322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141322
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`node-exporter`'s systemd collector seems to have broken in unstable. It returns the following error:

```
node_exporter[2912]: level=error ts=2021-10-12T04:46:00.184Z caller=collector.go:161 msg="collector failed" name=systemd duration_seconds=3.3302e-05 err="couldn't get dbus connection: dial unix /var/run/dbus/system_bus_socket: socket: address family not supported by protocol"
```

### Steps To Reproduce
Enable the node exporter with:

```
services.prometheus.exporters.node.enable = true;
services.prometheus.exporters.node.enabledCollectors = [ "systemd" ];
```

Run `journalctl -u prometheus-node-exporter` and find the following errors:

```
node_exporter[2912]: level=error ts=2021-10-12T04:46:00.184Z caller=collector.go:161 msg="collector failed" name=systemd duration_seconds=3.3302e-05 err="couldn't get dbus connection: dial unix /var/run/dbus/system_bus_socket: socket: address family not supported by protocol"
```

No systemd information is exported due to the above error.

### Expected behavior

It should be able to export systemd information.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/run/current-system/nixpkgs`
```

The commit is a custom one with a few changes based on 9bf75dd50b7b6d3ce6aaf6563db95f41438b9bdb, but everything related to `systemd`, `dbus` or `prometheus` are unchanged.

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: services.prometheus.exporters.node
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141322
